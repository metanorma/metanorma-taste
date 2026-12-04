# frozen_string_literal: true

require "fileutils"
require "metanorma"
require "moxml"
require "tmpdir"
require "yaml"

RSpec.describe "WMO flavor registry" do
  # The flavor registry is the processor config the wmo taste feeds to
  # the metanorma-generic Configuration through the :customize: document
  # attribute. Its merge semantics are per-key (metanorma-taste#252): a
  # key this file names replaces the iho base value; a key it does not
  # name keeps the base value. The S-411 corpus documents
  # (mn-samples-wmo#1) carry :status: in-force and :committee: jcomm;
  # both must resolve in this registry, or the flavor reports them as
  # unrecognised (metanorma-generic GENERIC_2 / GENERIC_3).
  subject(:registry) do
    YAML.safe_load(
      File.read(File.expand_path("../../../data/wmo/metanorma.yml", __dir__)),
    )
  end

  # Compile a document with the wmo taste into a temporary work root and
  # return its semantic XML. The compile pipeline is exercised per
  # example, as in compile_spec.rb.
  def compile_wmo_bibdata(adoc)
    Dir.mktmpdir("wmo-registry-spec") do |dir|
      docfile = File.join(dir, "probe.adoc")
      File.write(docfile, adoc)
      Metanorma::Compile.new.compile(docfile, type: "wmo",
                                              agree_to_terms: true)
      Moxml.new.parse(File.read(File.join(dir, "probe.xml")))
    end
  end

  def probe_adoc(status: nil, committee: nil)
    attrs = [":docfile: probe.adoc", ":mn-document-class: wmo",
             ":mn-output-extensions: xml", ":docnumber: 411",
             ":doctype: specification"]
    # The attribute block runs until the first blank line: optional
    # attributes must stay contiguous with the mandatory ones.
    attrs << ":status: #{status}" if status
    attrs << ":committee: #{committee}" if committee

    <<~ADOC
      = Probe document
      Author
      #{attrs.join("\n")}

      == Scope
      Probe text.
    ADOC
  end

  describe "stage registry" do
    it "keeps the existing WMO stage vocabulary" do
      expect(registry.fetch("stage_abbreviations").keys)
        .to contain_exactly("draft", "published", "withdrawn", "in-force")
      expect(registry.fetch("published_stages"))
        .to contain_exactly("published", "withdrawn", "in-force")
      expect(registry.fetch("default_stage")).to eq("published")
    end

    it "registers the in-force status as published and current" do
      expect(registry.fetch("stage_abbreviations")).to have_key("in-force")
      expect(registry.fetch("published_stages")).to include("in-force")
    end
  end

  describe "committee registry" do
    it "registers jcomm with its full name" do
      expect(registry.fetch("committees")).to eq([{
        "code" => "jcomm",
        "full_name" =>
          "Joint Technical Commission for Oceanography and Marine Meteorology",
      }])
    end
  end

  describe "corpus attribute resolution" do
    it "resolves the S-411 corpus status and committee without warnings" do
      xml = nil
      expect do
        xml = compile_wmo_bibdata(
          probe_adoc(status: "in-force", committee: "jcomm"),
        )
      end.not_to output(/not a recognised (status|committee)/).to_stderr

      # The compiled document carries the standoc default namespace, which
      # an unprefixed XPath never matches: address the nodes by local name.
      expect(xml.at("//*[local-name() = 'bibdata']" \
                    "/*[local-name() = 'status']/*[local-name() = 'stage']")&.text)
        .to eq("in-force")
      expect(xml.at("//*[local-name() = 'bibdata']" \
                    "/*[local-name() = 'contributor']" \
                    "[*[local-name() = 'role']" \
                    "/*[local-name() = 'description' and text() = 'committee']]" \
                    "/*[local-name() = 'organization']" \
                    "/*[local-name() = 'subdivision']/*[local-name() = 'name']")&.text)
        .to eq("jcomm")
    end

    it "still rejects an unregistered status" do
      expect do
        compile_wmo_bibdata(probe_adoc(status: "bogus-status"))
      end.to output(/bogus-status is not a recognised status/).to_stderr
    end

    it "still rejects an unregistered committee" do
      expect do
        compile_wmo_bibdata(probe_adoc(committee: "bogus-cmte"))
      end.to output(/bogus-cmte is not a recognised committee/).to_stderr
    end
  end
end
