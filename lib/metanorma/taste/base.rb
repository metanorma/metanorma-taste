# frozen_string_literal: true

require_relative "taste_config"
require_relative "doctype"
require_relative "stage"
require_relative "committee"

module Metanorma
  module Taste
    # Base processor for taste-specific document attribute handling
    #
    # This class handles the processing of AsciiDoc attributes for
    # taste-specific # document generation, including filename-based attributes,
    # value-based attributes, and doctype-specific transformations.
    #
    # @example Basic usage
    #   config = TasteConfig.from_yaml(yaml_content)
    #   base = Base.new("icc", config, directory: "data/icc")
    #
    #   attrs = [":doctype: specification", ":title: My Document"]
    #   options = {}
    #   processed_attrs = base.process_input_adoc_overrides(attrs, options)
    #
    # @example Processing workflow
    #   # 1. File-based attributes are added (copyright, logo, i18n)
    #   # 2. Base override attributes are applied
    #   # 3. Doctype-specific transformations are performed
    #   # 4. Boilerplate authority is set in options if copyright exists
    class Base
      # @return [String, Symbol] The flavor identifier (e.g., :icc, :elf)
      attr_reader :flavor

      # @return [TasteConfig] The taste configuration object
      attr_reader :config

      # @return [String] The directory in which the configuration for a taste
      # is stored, including file attributes
      attr_reader :directory

      # Mapping of value-based attribute configuration keys to AsciiDoc
      # attribute names
      #
      # This constant defines how base_override.value_attributes configuration
      # properties are translated into AsciiDoc document attributes.
      #
      # @example Configuration to attribute mapping
      #   config.base_override.value_attributes.publisher => :publisher:
      #   config.base_override.value_attributes.presentation_metadata_color_secondary => :presentation-metadata-color-secondary:
      #
      # TODO: metaprogramming to extract these from value_attributes.rb
      VALUE_ATTRIBUTE_MAPPINGS = {
        publisher: "publisher",
        publisher_abbr: "publisher_abbr",
        presentation_metadata_color_secondary: "presentation-metadata-color-secondary",
        presentation_metadata_backcover_text: "presentation-metadata-backcover-text",
        presentation_metadata_ul_label_list: "presentation-metadata-ul-label-list",
        presentation_metadata_annex_delim: "presentation-metadata-annex-delim",
        presentation_metadata_middle_title: "presentation-metadata-middle-title",
        presentation_metadata_ol_label_template_alphabet: "presentation-metadata-ol-label-template-alphabet",
        presentation_metadata_ol_label_template_alphabet_upper: "presentation-metadata-ol-label-template-alphabet_upper",
        presentation_metadata_ol_label_template_roman: "presentation-metadata-ol-label-template-roman",
        presentation_metadata_ol_label_template_roman_upper: "presentation-metadata-ol-label-template-roman_upper",
        presentation_metadata_ol_label_template_arabic: "presentation-metadata-ol-label-template-arabic",
        body_font: "body-font",
        header_font: "header-font",
        monospace_font: "monospace-font",
        fonts: "fonts",
        docidentifier: "docidentifier",
        output_extensions: "output-extensions",
        toclevels: "toclevels",
        htmltoclevels: "toclevels-html",
        doctoclevels: "toclevels-doc",
        pdftoclevels: "toclevels-pdf",
        toc_figures: "toc-figures",
        toc_tables: "toc-tables",
        toc_recommendations: "toc-recommendations",
        biblio_tag_display: "biblio-tag-display",
      }.freeze

      # Additive value attributes: if the document already has a value for this
      # attribute, add the taste config values to it
      VALUE_ATTR_ADDITIVE = {
        fonts: { delimiter: ";" }.freeze,
      }.freeze

      # The authority every flavor typesets numbers under unless its
      # config says otherwise: ISO 80000-1 (comma decimal, space
      # grouping). A document attribute of the same name wins over it.
      DEFAULT_NUMBER_AUTHORITY = "iso-80000-1"

      # Initialize a new Base processor
      #
      # @param flavor [String, Symbol] The taste flavor identifier
      # @param config [TasteConfig] The taste configuration object
      # @param directory [String] The base directory for taste files (default: current directory)
      #
      # @example
      #   config = TasteConfig.from_yaml(File.read("config.yaml"))
      #   base = Base.new("icc", config, directory: "data/icc")
      def initialize(flavor, config, directory: Dir.pwd,
                     directory_search_path: nil)
        @flavor = flavor
        @config = config
        @directory = directory
        # Ordered list of directories to resolve asset filenames against:
        # [own_dir, parent_dir, ...] for an inheriting taste, or just
        # [own_dir] otherwise. Lets an inheriting taste ship only its own
        # overriding assets while reusing the parent taste's files.
        @directory_search_path = directory_search_path || [directory]
      end

      # Process input AsciiDoc attributes with taste-specific overrides
      #
      # This is the main entry point for attribute processing. It applies
      # file-based overrides, base configuration overrides, and doctype
      # transformations to the input attributes.
      #
      # @param attrs [Array<String>] Array of AsciiDoc attribute strings
      # @param options [Hash] Options hash that may be modified with additional
      # settings
      # @return [Array<String>] Modified array of AsciiDoc attributes
      #
      # @example
      #   attrs = [":doctype: specification", ":title: My Document"]
      #   options = {}
      #   result = base.process_input_adoc_overrides(attrs, options)
      #   # => [":doctype: specification", ":title: My Document", ":publisher: ICC", ...]
      def process_input_adoc_overrides(attrs, options)
        # Insert new attributes after the second element
        # (or at the end if fewer elements)
        insertion_index = calculate_insertion_index(attrs)
        # Build and insert override attributes
        attrs, override_attrs = build_all_attribute_overrides(attrs)
        unless override_attrs.empty?
          attrs.insert(insertion_index,
                       *override_attrs)
        end

        # Set boilerplate authority in options if copyright notice exists
        set_boilerplate_authority_option(options)

        attrs
      end

      # Build all attribute overrides from various sources
      #
      # This method coordinates the building of attributes from:
      # - Filename-based attributes (copyright, logo, i18n, stylesheets)
      # - Value-based attributes (publisher, fonts, presentation metadata)
      # - Doctype-specific overrides
      # - Committee overrides
      #
      # @param attrs [Array<String>] Original attributes array
      # @return [Array<Array<String>, Array<String>>] Tuple of [original_attrs, override_attrs]
      def build_all_attribute_overrides(attrs)
        override_attrs = []
        # Add attributes from different sources
        add_file_based_overrides(override_attrs, attrs)
        add_base_configuration_overrides(override_attrs, attrs)
        add_number_authority_overrides(override_attrs, attrs)
        add_bibliography_sort_overrides(override_attrs)
        add_urn_generation_overrides(override_attrs, attrs)
        apply_doctype_overrides(attrs, override_attrs)
        apply_stage_overrides(attrs, override_attrs)
        apply_committee_overrides(attrs, override_attrs)
        [attrs, override_attrs]
      end

      private

      # Calculate the appropriate insertion index for new attributes
      #
      # Attributes are inserted after the second element to maintain
      # proper AsciiDoc document structure.
      #
      # @param attrs [Array] The attributes array
      # @return [Integer] The insertion index
      def calculate_insertion_index(attrs)
        [attrs.length, 2].min
      end

      # Add filename-based attribute overrides
      #
      # Processes filename-based configuration properties
      # from base_override.filename_attributes
      # and adds corresponding attributes if the files exist.
      #
      # @param override_attrs [Array<String>] Attributes to append to
      # @param attrs [Array<String>] Existing document attributes
      def add_file_based_overrides(override_attrs, attrs)
        file_override_mappings.each do |config_attr, attr_name|
          # An explicit document policy takes precedence over the taste.
          next if config_attr == :validation_config &&
            document_attributes(attrs).key?(attr_name)

          add_file_override(override_attrs, config_attr, attr_name)
        end
      end

      # Get the mapping of filename-based configuration attributes to AsciiDoc
      # attributes
      #
      # @return [Hash<Symbol, String>] Mapping of config attributes to AsciiDoc
      # attribute names
      def file_override_mappings
        {
          copyright_notice: "boilerplate-authority",
          validation_config: "validation-config",
          publisher_logo: "publisher_logo",
          i18n_dictionary: "i18nyaml",
          htmlcoverpage: "htmlcoverpage",
          htmlintropage: "htmlintropage",
          htmlstylesheet: "htmlstylesheet",
          htmlstylesheet_override: "htmlstylesheet-override",
          wordcoverpage: "wordcoverpage",
          wordintropage: "wordintropage",
          wordstylesheet: "wordstylesheet",
          wordstylesheet_override: "wordstylesheet-override",
          header: "header",
          standardstylesheet: "standardstylesheet",
          standardstylesheet_override: "standardstylesheet-override",
          pdfstylesheet: "pdf-stylesheet",
          pdfstylesheet_override: "pdf-stylesheet-override",
          customize: "customize",
          coverpage_image: "coverpage-image",
          backpage_image: "backpage-image",
          coverpage_pdf_portfolio: "coverpage-pdf-portfolio",
          relaton_render_config: "relaton-render-config",
        }
      end

      # Add a single file-based override attribute
      #
      # @param override_attrs [Array<String>] Array to append to
      # @param config_attr [Symbol] Configuration attribute name
      # @param attr_name [String] AsciiDoc attribute name
      def add_file_override(override_attrs, config_attr, attr_name)
        filepath = file_path_for(config_attr)
        return unless filepath && File.exist?(filepath)

        override_attrs << ":#{attr_name}: #{filepath}"
      end

      # Get the full file path for a filename-based configuration attribute
      #
      # @param config_attr [Symbol] The configuration attribute name
      # @return [String, nil] The full file path, or nil if not configured
      #
      # @example
      #   file_path_for(:copyright_notice)  # => "data/icc/copyright.adoc"
      #   file_path_for(:publisher_logo)    # => "data/icc/logo.svg"
      def file_path_for(config_attr)
        return nil unless @config.base_override&.filename_attributes

        filename = @config.base_override.filename_attributes.send(config_attr)
        return nil unless filename

        # Resolve against the search path (own dir first, then any inherited
        # parent dirs); fall back to own dir so add_file_override's existence
        # guard still drops truly-missing files (behaviour for a single-entry
        # search path is identical to the previous File.join(@directory, ...)).
        @directory_search_path.map { |dir| File.join(dir, filename) }
          .find { |path| File.exist?(path) } || File.join(@directory, filename)
      end

      # Add value-based configuration override attributes
      #
      # Processes base_override.value_attributes configuration and adds
      # corresponding AsciiDoc attributes for each configured property.
      #
      # @param override_attrs [Array<String>] Array to append override attributes to
      # @param attrs [Array<String>] Existing document attributes
      def add_base_configuration_overrides(override_attrs, attrs)
        @config.base_override&.value_attributes or return
        VALUE_ATTRIBUTE_MAPPINGS.each do |config_key, attr_key|
          value = @config.base_override.value_attributes.send(config_key)
          value or next
          value += add_base_configuration_additive(config_key, attr_key, attrs)
          override_attrs << ":#{attr_key}: #{value}"
        end
      end

      # Emit the publisher bibliography sort order as
      # :sort-biblio-<abbrev>: <rank>: <name> document attributes, one per
      # configured publisher. The shared Metanorma::Standoc::Ref sort helpers
      # read these to override the base flavour's built-in publisher ranking.
      def add_bibliography_sort_overrides(override_attrs)
        items = @config.base_override&.bibliography_sort or return
        items.each do |item|
          item.abbrev.to_s.empty? and next
          override_attrs <<
            ":sort-biblio-#{item.abbrev}: #{item.rank}: #{item.name}"
        end
      end

      # The number authority: +:number-authority:+ (and the configured
      # +:number-authority-format:+) document attributes, read by isodoc
      # and plurimath. Every flavor typesets numbers under ISO 80000-1;
      # the config's numbers section overrides that default, and a
      # document attribute of the same name wins over both.
      def add_number_authority_overrides(override_attrs, attrs)
        numbers = @config.base_override&.numbers
        authority = numbers&.authority.to_s
        authority = DEFAULT_NUMBER_AUTHORITY if authority.empty?
        unless document_attribute?(attrs, "number-authority")
          override_attrs << ":number-authority: #{authority}"
        end
        format = numbers&.format.to_s
        if !format.empty? && !document_attribute?(attrs, "number-authority-format")
          override_attrs << ":number-authority-format: #{format}"
        end
      end

      def document_attribute?(attrs, name)
        attrs.any? do |attr|
          attr.start_with?(":#{name}: ") || attr == ":#{name}:"
        end
      end

      # If config base attribute already appears as a document attribute,
      # and expect it to be additive, add the old value before the config value
      def add_base_configuration_additive(config_key, attr_key, attrs)
        delim = VALUE_ATTR_ADDITIVE.dig(config_key, :delimiter)
        idx = attrs.find_index { |x| x.start_with?(":#{attr_key}: ") }
        if delim && idx
          old_val = attrs.delete_at(idx)
          delim + old_val.sub(":#{attr_key}: ", "").strip
        else ""
        end
      end

      # Generate the document's bibdata URN when the taste configures a
      # generator (+base-override.urn-generator+) and emits it as the
      # +:urn:+ document attribute; the base flavour's urn propagation
      # carries it into bibdata (metanorma-iho#579).
      #
      # An explicit +:urn:+ in the document wins: generation runs only on
      # its absence, so documents whose printed URN differs from the
      # generated form keep their transcribed value. When the generator
      # yields nothing (the document lacks the identifier fields), no
      # attribute is added and the bibdata carries no URN.
      def add_urn_generation_overrides(override_attrs, attrs)
        generator = @config.base_override&.urn_generator
        return if generator.to_s.empty?
        return if attrs.any? { |a| a =~ /\A:urn:(\s|$)/i }

        load_urn_generator_shim(generator)
        urn = Taste::UrnGenerator.generate(generator, document_attributes(attrs))
        return if urn.to_s.empty?

        override_attrs << ":urn: #{urn}"
      end

      # Require the taste's optional data/<taste>/urn_generator.rb shim
      # once; it registers the generator named by the config. Only the
      # generator's artefact gem is required, and only for builds that
      # use the generator. A worker Ractor cannot require a file (Ruby <
      # 3.4 forbids it), so the boot phase loads the shim on the main
      # Ractor and publishes the registry; a worker runs the published
      # generator.
      def load_urn_generator_shim(_generator_name)
        Taste::UrnGenerator.load_shim(@directory)
      rescue Taste::UrnGenerator::GeneratorLoadError => e
        raise Taste::UrnGenerator::GeneratorLoadError,
              "Taste #{@flavor} declares urn-generator " \
              "'#{@config.base_override.urn_generator}' but its shim " \
              "could not be loaded (#{e.message}); add the gem it needs " \
              "to your bundle."
      end

      # The document's header attributes as a lowercased name => value
      # hash (Asciidoctor treats attribute names case-insensitively).
      def document_attributes(attrs)
        attrs.each_with_object({}) do |line, hash|
          match = /\A:([^:]+):(?:[ \t]*(.*))?\z/.match(line)
          hash[match[1].downcase] = match[2].to_s.strip if match
        end
      end

      # Set the boilerplate authority option if copyright notice exists
      #
      # This method checks for the existence of a copyright notice file
      # and sets the appropriate option for boilerplate processing.
      #
      # @param options [Hash] Options hash to modify
      def set_boilerplate_authority_option(options)
        copyright_file = copyright_notice_path
        return unless copyright_file && File.exist?(copyright_file)

        options[":boilerplate-authority:"] = copyright_file
      end

      # Get the full path to the copyright notice file
      #
      # @return [String, nil] The copyright notice file path, or nil if not configured
      #
      # @example
      #   copyright_notice_path  # => "data/icc/copyright.adoc"
      def copyright_notice_path
        file_path_for(:copyright_notice)
      end

      # Get the full path to the publisher logo file
      #
      # @return [String, nil] The publisher logo file path, or nil if not configured
      #
      # @example
      #   publisher_logo_path  # => "data/icc/logo.svg"
      def publisher_logo_path
        file_path_for(:publisher_logo)
      end

      # Get the full path to the i18n dictionary file
      #
      # @return [String, nil] The i18n dictionary file path, or nil if not configured
      #
      # @example
      #   i18n_dictionary_path  # => "data/icc/i18n.yaml"
      def i18n_dictionary_path
        file_path_for(:i18n_dictionary)
      end
    end
  end
end
