# frozen_string_literal: true

module Metanorma
  module Taste
    # Registry of bibdata-URN generators contributed by tastes.
    #
    # A taste declares a generator by name in its config
    # (+base-override.urn-generator+, e.g. +urn-generator: <name>+)
    # and provides the implementation in an optional
    # +data/<taste>/urn_generator.rb+ shim, which calls {.register} on
    # load. The shim is required lazily on the generator's first use, so
    # the artefact gem it needs (e.g. pubid) loads only for builds that
    # use the generator; metanorma-taste carries no dependency on it.
    #
    # A generator receives the document's header attributes as a
    # lowercased name => value hash and returns the URN string, or nil
    # when the document lacks the identifier fields the generator needs
    # (no URN is then emitted, and the base flavor's urn propagation
    # stays inert).
    #
    # The registry follows the two-tier Context law:
    #
    # * GLOBAL READ-ONLY content can be shared. A generator implemented as
    #   a module (answering +.call+) is shareable; once the main Ractor
    #   has loaded the shim and published ({publish_ractor_state!}), every
    #   worker Ractor runs the same module.
    # * CONTEXT information is likely not to be shared. The registry
    #   table itself is per Ractor: the main Ractor's registrations live in
    #   its own ivar, a worker's own registrations in that Ractor's local
    #   storage. A block registered at top level (its self is +main+) is
    #   not shareable and stays main-only.
    module UrnGenerator
      # Raised when the taste config names a generator no shim registered.
      class UnknownGeneratorError < StandardError; end

      # Raised when the generator's artefact gem cannot be loaded.
      class GeneratorLoadError < StandardError; end

      # Raised when a worker Ractor asks for a generator that was
      # registered only as a non-shareable block on the main Ractor.
      class UnshareableGeneratorError < StandardError; end

      # A worker Ractor's own registrations (its registry table).
      WORKER_REGISTRY_SLOT = :metanorma_taste_urn_generator_registry

      class << self
        # Register a generator under +name+: either +callable+ (an object
        # answering +#call+, e.g. a module — shareable, so it reaches
        # worker Ractors) or the +block+ (main Ractor only).
        def register(name, callable = nil, &block)
          generator = callable || block
          unless generator
            raise ArgumentError, "a generator callable or block is required"
          end

          registry[normalized_name(name)] = generator
        end

        # Run the named generator over +attrs+.
        #
        # @param name [String, Symbol] the +urn-generator+ config value
        # @param attrs [Hash{String => String}] document header attributes
        # @return [String, nil] the URN, or nil when the document lacks the
        #   fields the generator needs
        # @raise [UnknownGeneratorError] when +name+ is not registered
        # @raise [UnshareableGeneratorError] when a worker Ractor asks for a
        #   generator the main Ractor registered as a plain block
        def generate(name, attrs)
          generator = registry[normalized_name(name)] or
            raise UnknownGeneratorError,
                  "Unknown urn-generator: #{name} (its data/<taste>/" \
                  "urn_generator.rb shim did not register it, or the " \
                  "main Ractor has not loaded it — see load_shim)"

          unless main_ractor? || shareable_generator?(generator)
            raise UnshareableGeneratorError,
                  "urn-generator #{name} is a plain block and cannot run " \
                  "in a worker Ractor; implement it as a module answering " \
                  ".call (see the taste's data/<taste>/urn_generator.rb shim)"
          end

          generator.call(attrs)
        end

        # The registry table: the main Ractor's own, or in a worker Ractor
        # the shareable table published by {publish_ractor_state!} (a
        # worker that registers its own generator extends its local copy).
        def registry
          return @registry ||= {} if main_ractor?

          published = published_state
          Thread.current[WORKER_REGISTRY_SLOT] ||= published&.dup || {}
        end

        # Require the taste's +data/<taste>/urn_generator.rb+ shim. Only the
        # main Ractor can require a file (Ruby < 3.4 forbids it in a
        # worker), so the boot phase loads the shim for every taste in use
        # and publishes; a worker skips the require.
        #
        # @param directory [String] the taste's data directory
        # @raise [GeneratorLoadError] when the shim exists but cannot load
        def load_shim(directory)
          path = File.join(directory, "urn_generator.rb")
          return unless File.exist?(path)
          return unless main_ractor?

          require path
        rescue LoadError => e
          raise GeneratorLoadError,
                "The taste's urn_generator.rb shim could not be loaded " \
                "(#{e.message}); add the gem it needs to your bundle."
        end

        # Publish the main Ractor's registrations as a shareable table so
        # worker Ractors can run the generators. Only shareable generators
        # (modules) cross; plain blocks stay main-only and a worker asking
        # for one gets {UnshareableGeneratorError}. Call after the shims
        # of every taste in use are loaded (TasteRegister.publish_ractor_state!
        # calls it).
        def publish_ractor_state!
          return unless main_ractor? && defined?(::Ractor)

          shareable = registry.select do |_, generator|
            shareable_generator?(generator)
          end
          @published_state = ::Ractor.make_shareable(shareable)
        end

        # Config names are hyphenated ("my-generator"); Ruby identifiers in
        # shims are underscored. Both spellings resolve to one key.
        def normalized_name(name)
          name.to_s.tr("-", "_").to_sym
        end

        private

        def main_ractor?
          !defined?(::Ractor) || ::Ractor.current == ::Ractor.main
        end

        # The shareable table published for worker Ractors, or nil before
        # {publish_ractor_state!} ran.
        def published_state
          return unless defined?(@published_state)

          @published_state
        end

        # A module's methods live on the module (shareable), so a worker
        # can call it; a Proc is shareable only when its self is.
        def shareable_generator?(generator)
          return true if generator.is_a?(Module)

          defined?(::Ractor) && ::Ractor.shareable?(generator)
        end
      end
    end
  end
end
