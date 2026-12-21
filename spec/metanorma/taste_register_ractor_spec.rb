require_relative "../spec_helper"
require "open3"
require "rbconfig"

# The register publishes a shareable snapshot of its loaded state in the
# main Ractor; a non-main Ractor's TasteRegister.instance builds a per-Ractor
# register from it without reading the taste data files. Each example runs
# in a child Ruby process: publish_ractor_state! deep-freezes the process's
# taste configs.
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

      # the main Ractor's register still works after publishing
      main = Metanorma::TasteRegister.instance
      raise "main" unless main.get_config(:icc).owner == "International Color Consortium"
      puts "RACTOR_OK"
    RUBY
    expect(status.success?).to be(true), out
    expect(out).to include("RACTOR_OK")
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
