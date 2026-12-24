require_relative "../../spec_helper"
require "open3"
require "rbconfig"

# The urn-generator registry follows the two-tier Context law: the registry
# table is per Ractor (the main Ractor's registrations stay in its ivar, a
# worker's in its Ractor-local storage), and only shareable generators —
# modules — cross the boundary through publish_ractor_state!. A plain block
# (its self is +main+) stays main-only. Each example runs in a child Ruby
# process: publish_ractor_state! deep-freezes the process's registrations.
RSpec.describe "Metanorma::Taste::UrnGenerator from a non-main Ractor" do
  def run_script(body)
    script = <<~RUBY
      require "timeout"
      require "metanorma-taste"
      #{body}
    RUBY
    lib = File.expand_path("../../lib", __dir__)
    Open3.capture2e(RbConfig.ruby, "-I", lib, "-e", script)
  end

  it "runs a module generator registered on the main Ractor" do
    out, status = run_script(<<~'RUBY')
      module SpecUrnGenerator
        def self.call(attrs)
          "urn:x:#{attrs['docnumber']}"
        end
      end
      Metanorma::Taste::UrnGenerator.register("spec-gen", SpecUrnGenerator)
      Metanorma::Taste::UrnGenerator.publish_ractor_state!

      ractor = Ractor.new do
        begin
          [:ok, Metanorma::Taste::UrnGenerator.generate("spec-gen", { "docnumber" => "42" })]
        rescue Exception => e
          [:err, e.class.name, e.message]
        end
      end
      got = Timeout.timeout(60) do
        defined?(Ractor::Port) ? ractor.value : ractor.take
      end
      raise got.inspect unless got[0] == :ok
      raise "urn #{got.inspect}" unless got[1] == "urn:x:42"
      puts "RACTOR_OK"
    RUBY
    expect(status.success?).to be(true), out
    expect(out).to include("RACTOR_OK")
  end

  it "runs the iala taste's pubid-iala generator in a worker" do
    out, status = run_script(<<~'RUBY')
      config = Metanorma::TasteRegister.get_config("iala")
      Metanorma::Taste::UrnGenerator.load_shim(config.directory)
      Metanorma::Taste::UrnGenerator.publish_ractor_state!

      ractor = Ractor.new do
        begin
          attrs = { "series" => "G", "docnumber" => "1199", "edition" => "1.0" }
          [:ok, Metanorma::Taste::UrnGenerator.generate("pubid-iala", attrs)]
        rescue Exception => e
          [:err, e.class.name, e.message]
        end
      end
      got = Timeout.timeout(60) do
        defined?(Ractor::Port) ? ractor.value : ractor.take
      end
      raise got.inspect unless got[0] == :ok
      raise "urn #{got.inspect}" unless got[1] == "urn:mrn:iala:pub:g1199:ed1.0"
      puts "RACTOR_OK"
    RUBY
    expect(status.success?).to be(true), out
    expect(out).to include("RACTOR_OK")
  end

  it "does not leak a main-Ractor block registration into a worker" do
    out, status = run_script(<<~'RUBY')
      Metanorma::Taste::UrnGenerator.register("spec-block") { |_attrs| "urn:x:block" }
      Metanorma::Taste::UrnGenerator.publish_ractor_state!

      ractor = Ractor.new do
        begin
          Metanorma::Taste::UrnGenerator.generate("spec-block", {})
          [:ok, :leaked]
        rescue Metanorma::Taste::UrnGenerator::UnknownGeneratorError,
               Metanorma::Taste::UrnGenerator::UnshareableGeneratorError => e
          [:ok, e.class.name]
        end
      end
      got = Timeout.timeout(60) do
        defined?(Ractor::Port) ? ractor.value : ractor.take
      end
      raise got.inspect unless got[0] == :ok
      raise "leaked #{got.inspect}" if got[1] == :leaked
      puts "RACTOR_OK"
    RUBY
    expect(status.success?).to be(true), out
    expect(out).to include("RACTOR_OK")
  end
end
