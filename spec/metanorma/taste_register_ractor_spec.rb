require_relative "../spec_helper"
require "open3"
require "rbconfig"

# The register publishes a shareable snapshot of its loaded state in the
# main Ractor; a non-main Ractor's TasteRegister.instance builds a per-Ractor
# register from it without reading the taste data files. Each example runs
# in a child Ruby process: publish_ractor_state! deep-freezes the process's
# taste configs, and defines the per-taste classes before any worker can ask
# for one — Ruby 4.1 raises Ractor::IsolationError when a worker sets a
# constant of a module the main Ractor created.
RSpec.describe "Metanorma::TasteRegister from a non-main Ractor" do
  def run_script(body)
    script = <<~RUBY
      require "timeout"
      require "metanorma-taste"
      #{body}
    RUBY
    lib = File.expand_path("../../lib", __dir__)
    Open3.capture2e(RbConfig.ruby, "-I", lib, "-e", script)
  end

  it "lets a worker build its register from the published state" do
    out, status = run_script(<<~'RUBY')
      Metanorma::TasteRegister.publish_ractor_state!

      ractor = Ractor.new do
        begin
          reg = Metanorma::TasteRegister.instance
          [:ok, {
            tastes: reg.available_tastes.sort,
            owner: reg.get_config(:icc).owner,
            directory: reg.get_config(:icc).directory,
            flavor: reg.get(:icc).flavor,
            klass: reg.get(:icc).class.name.to_s,
            fonts: Metanorma::TasteRegister.fonts_manifest(:"oiml-cs"),
            transformers: Metanorma::TasteRegister.document_transformers_for(:icc),
            site: Metanorma::TasteRegister.site_profile(:wmo),
          }]
        rescue Exception => e
          [:err, e.class.name, e.message]
        end
      end
      got = Timeout.timeout(60) do
        defined?(Ractor::Port) ? ractor.value : ractor.take
      end
      raise got.inspect unless got[0] == :ok

      out = got[1]
      raise "tastes #{out[:tastes].inspect}" unless out[:tastes].include?(:icc)
      raise "owner" unless out[:owner] == "International Color Consortium"
      raise "directory" unless out[:directory]&.end_with?("data/icc")
      raise "flavor" unless out[:flavor] == :icc
      raise "fonts" unless out[:fonts] == { "Jost" => [300, 400, 600] }
      raise "transformers" unless out[:transformers] == {}
      raise "site" unless out[:site].nil?

      # Ruby 4.1 raises Ractor::IsolationError when a worker sets a constant
      # of a module the main Ractor created, so the taste's class must have
      # been defined by the main Ractor when it published its state.
      raise "class #{out[:klass].inspect}" unless out[:klass] == "Metanorma::Taste::Icc"
      raise "not published" unless Metanorma::Taste.const_defined?(:Icc)

      # the main Ractor's register still works after publishing
      main = Metanorma::TasteRegister.instance
      raise "main" unless main.get_config(:icc).owner == "International Color Consortium"
      puts "RACTOR_OK"
    RUBY
    expect(status.success?).to be(true), out
    expect(out).to include("RACTOR_OK")
  end

  it "gives a taste the worker registers a class local to its Ractor" do
    out, status = run_script(<<~'RUBY')
      require "tmpdir"
      dir = Dir.mktmpdir("taste-worker-local")
      File.write(File.join(dir, "config.yaml"), <<~YAML)
        ---
        flavor: worker-local
        owner: Worker Local
        base-flavor: iso
        base-override:
          value-attributes:
            publisher: Worker Local
            publisher_abbr: WL
            output-extensions: xml,html
      YAML

      Metanorma::TasteRegister.publish_ractor_state!

      ractor = Ractor.new(dir) do |dir|
        begin
          reg = Metanorma::TasteRegister.instance
          reg.register_taste_directory(dir)
          taste = reg.get("worker-local")
          [:ok, {
            tastes: reg.available_tastes.include?(:"worker-local"),
            flavor: taste.flavor,
            klass: taste.class.name.to_s,
          }]
        rescue Exception => e
          [:err, e.class.name, e.message]
        end
      end
      got = Timeout.timeout(60) do
        defined?(Ractor::Port) ? ractor.value : ractor.take
      end
      raise got.inspect unless got[0] == :ok

      out = got[1]
      raise "tastes" unless out[:tastes]
      raise "flavor" unless out[:flavor] == :"worker-local"
      # not named from the worker: defining Taste::WorkerLocal there would
      # be the Ruby 4.1 Ractor::IsolationError
      raise "class #{out[:klass].inspect}" unless out[:klass].empty?
      raise "worker leaked a constant" if Metanorma::Taste.const_defined?(:WorkerLocal)
      puts "WORKER_LOCAL_OK"
    RUBY
    expect(status.success?).to be(true), out
    expect(out).to include("WORKER_LOCAL_OK")
  end

  it "raises when the main Ractor has not published its state" do
    out, status = run_script(<<~'RUBY')
      ractor = Ractor.new do
        begin
          Metanorma::TasteRegister.instance
          [:ok]
        rescue Exception => e
          [:err, e.class.name, e.message]
        end
      end
      got = Timeout.timeout(60) do
        defined?(Ractor::Port) ? ractor.value : ractor.take
      end
      raise got.inspect unless got[0] == :err
      raise got.inspect unless got[1] ==
        "Metanorma::TasteRegister::RactorStateNotPublishedError"
      puts "UNPUBLISHED_OK"
    RUBY
    expect(status.success?).to be(true), out
    expect(out).to include("UNPUBLISHED_OK")
  end
end
