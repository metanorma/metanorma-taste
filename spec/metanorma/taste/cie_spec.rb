# frozen_string_literal: true

require "fileutils"
require "metanorma"
require "moxml"
require "tmpdir"
require "yaml"

RSpec.describe "CIE taste" do
  subject(:config) do
    YAML.safe_load(
      File.read(File.expand_path("../../../data/cie/config.yaml", __dir__)),
    )
  end

  def compile_cie_bibdata
    Dir.mktmpdir("cie-taste-spec") do |dir|
      docfile = File.join(dir, "probe.adoc")
      File.write(docfile, probe_adoc)
      Metanorma::Compile.new.compile(docfile, type: "cie",
                                              agree_to_terms: true)
      Moxml.new.parse(File.read(File.join(dir, "probe.xml")))
    end
  end

  def probe_adoc
    <<~ADOC
      = Probe Technical Note
      Author
      :docfile: probe.adoc
      :mn-document-class: cie
      :mn-output-extensions: xml
      :language: en
      :docnumber: 001
      :copyright-year: 2014
      :doi: 10.25039/TN.001.2014
      :isbn: 978-3-902842-81-7
      :doctype: technical-note
      :docstage: 60
      :docsubstage: 60

      == Scope
      Probe text.
    ADOC
  end

  it "maps technical-note onto the ISO technical report, abbreviated TN" do
    expect(config.fetch("base-flavor")).to eq("iso")
    expect(config.fetch("doctypes")).to eq([{
      "taste" => "technical-note",
      "base" => "technical-report",
      "abbrev" => "TN",
    }])
  end

  it "renders the CIE Technical Note identifier" do
    xml = compile_cie_bibdata
    id = xml.at("//*[local-name() = 'bibdata']" \
                "/*[local-name() = 'docidentifier']")
    expect(id.text).to eq("CIE TN 001:2014")
    expect(id["primary"]).to eq("true")
  end

  it "carries the taste doctype, its label alias and abbreviation" do
    xml = compile_cie_bibdata
    doctype = xml.at("//*[local-name() = 'bibdata']/*[local-name() = 'ext']" \
                     "/*[local-name() = 'doctype']")
    expect(doctype.text).to eq("technical-report")
    expect(doctype["abbreviation"]).to eq("TN")
    expect(xml.at("//*[local-name() = 'presentation-metadata']" \
                  "/*[local-name() = 'doctype-alias']")&.text)
      .to eq("technical-note")
  end

  it "carries the DOI and the ISBN from the document attributes" do
    xml = compile_cie_bibdata
    expect(xml.at("//*[local-name() = 'bibdata']/*[local-name() = 'uri']")&.text)
      .to eq("10.25039/TN.001.2014")
    expect(xml.at("//*[local-name() = 'bibdata']" \
                  "/*[local-name() = 'uri']/@type")&.value).to eq("doi")
    expect(xml.at("//*[local-name() = 'bibdata']" \
                  "/*[local-name() = 'docidentifier'][@type = 'ISBN']")&.text)
      .to eq("978-3-902842-81-7")
  end

  it "publishes under the CIE name" do
    xml = compile_cie_bibdata
    org = xml.at("//*[local-name() = 'bibdata']" \
                 "/*[local-name() = 'contributor']" \
                 "[*[local-name() = 'role'][@type = 'publisher']]" \
                 "/*[local-name() = 'organization']")
    expect(org.at("./*[local-name() = 'name']")&.text)
      .to eq("International Commission on Illumination")
    expect(org.at("./*[local-name() = 'abbreviation']")&.text).to eq("CIE")
  end

  it "replaces the ISO boilerplate with the CIE copyright" do
    xml = compile_cie_bibdata
    boilerplate = xml.at("//*[local-name() = 'boilerplate']")
    expect(boilerplate.to_s).to include("International Commission on Illumination")
    expect(boilerplate.to_s).not_to match(/ISO/)
  end
end
