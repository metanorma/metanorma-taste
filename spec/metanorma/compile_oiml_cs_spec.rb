# frozen_string_literal: true

require "spec_helper"
require "metanorma"
require "json"
require "nokogiri"
require "open3"
require "rbconfig"
require "tmpdir"

RSpec.describe Metanorma::Compile do
  it "renders OIML-CS procedures with ISO warnings", :aggregate_failures do
    Dir.mktmpdir do |dir|
      expect { compile_document(dir, procedure) }.not_to raise_error
      expect(warning_ids(dir)).to include(*%w[ISO_30 ISO_127 ISO_132 ISO_139])
      expect_oiml_cs_branding(dir)
    end
  end

  it "renders OIML-CS OD-02 HTML in a fresh Ruby process" do
    Dir.mktmpdir do |dir|
      compile_document(dir, operational_document)
      expect_oiml_cs_branding(dir)
      expect(html_page(dir).text).to include("defines the duties")
    end
  end

  it "renders OD-02 when the taste was cached before Metanorma loaded" do
    Dir.mktmpdir do |dir|
      compile_document(dir, operational_document, lookup_first: true)
      expect_oiml_cs_branding(dir)
    end
  end

  it "prints the full OIML name below the French name on PDF covers" do
    names = [
      ["Organisation Internationale", "de Métrologie Légale"],
      ["International Organization", "of Legal Metrology"],
    ]
    expect(pdf_cover_names).to eq(names)
  end

  it "uses the presentation title for PDF bodies without a part number" do
    expect(pdf_body_title).to eq("Appeals and disputes")
  end

  it "heads numbered PDF bodies with the part number and part title" do
    expect(pdf_body_title(2)).to eq("Part 2 - Procedures")
  end

  def pdf_stylesheet
    path = File.expand_path("../../data/oiml-cs/oiml.xsl", __dir__)
    Nokogiri::XML(File.read(path))
  end

  def pdf_heading_transform
    # Isolate the heading override and stub ISO's language and label lookups.
    sheet = pdf_stylesheet
    heading = sheet.at_xpath(
      "//xsl:template[contains(@match, 'zzSTDTitle1') and not(@mode)]",
    )
    sheet.root.children.remove
    sheet.root.add_child(heading)
    sheet.root.add_child(<<~XSL)
      <xsl:template name="getLang">en</xsl:template>
      <xsl:template name="getLocalizedString"><xsl:param name="key"/>Part</xsl:template>
    XSL
    Nokogiri::XSLT(sheet.to_xml)
  end

  def pdf_body_title(part = nil)
    identifier = %(<project-number part="#{part}">1</project-number>) if part
    document = Nokogiri::XML(<<~XML)
      <metanorma xmlns="https://www.metanorma.org/ns/standoc">
        <bibdata>
          <title type="title-part" language="en">Procedures</title>
          <ext><structuredidentifier>#{identifier}</structuredidentifier></ext>
        </bibdata>
        <sections><p class="zzSTDTitle1"><span>Appeals and disputes</span></p></sections>
      </metanorma>
    XML
    pdf_heading_transform.transform(document).root.text
  end

  def pdf_cover_names
    cover = pdf_stylesheet.at_xpath("//xsl:template[@name='cover-page']")
    titles = cover.xpath(".//xsl:call-template[@name='insert_oiml_title']")
    titles.map { |title| title.xpath("xsl:with-param").map(&:text) }
  end

  def html_page(dir)
    Nokogiri::HTML(File.read(File.join(dir, "document.html")))
  end

  def expect_oiml_cs_branding(dir)
    page = html_page(dir)
    expect(page.at_css(".cover-publisher")&.text)
      .to eq("OIML Certification System")
    expect(page.at_css('[aria-label="OIML-CS logo"] svg')).not_to be_nil
  end

  def warning_ids(dir)
    report = JSON.parse(File.read(File.join(dir, "document.diagnostics.json")))
    report.fetch("diagnostics").filter_map do |entry|
      entry["rule_id"] if entry["policy"] == "warning"
    end
  end

  # An earlier compile can load the MathML models and mask a first-build
  # failure, so each document has to be the first in its own Ruby process.
  def compile_document(dir, source, lookup_first: false)
    path = File.join(dir, "document.adoc")
    File.write(path, source)
    script = <<~RUBY
      if #{lookup_first}
        require "metanorma-taste"
        Metanorma::TasteRegister.get("oiml-cs")
      end
      require "metanorma"
      Metanorma::Compile.new.compile(
        ARGV.fetch(0), type: "oiml-cs", extension_keys: %i[xml html],
        agree_to_terms: true
      )
    RUBY
    lib = File.expand_path("../../lib", __dir__)
    # Keep the multiline script out of the Windows command line.
    output, status = Open3.capture2e(
      RbConfig.ruby, "-I", lib, "-", path, stdin_data: script
    )
    raise output unless status.success?
  end

  def operational_document
    <<~ADOC
      = Test Laboratories Forum
      :docidentifier: OIML-CS OD-02
      :doctype: operational-document
      :title-main-en: Test Laboratories Forum
      :edition: 2024
      :revdate: 2024-03-11
      :copyright-year: 2024
      :language: en
      :docstage: 60
      :docsubstage: 60
      :mn-document-class: oiml-cs
      :mn-output-extensions: xml,html
      :local-cache-only:

      == Scope

      This document defines the duties of the Test Laboratories Forum.
    ADOC
  end

  def procedure
    <<~ADOC
      = Appeals
      :docidentifier: OIML-CS PD-01
      :doctype: procedural-document
      :title-main-en: Appeals
      :language: en
      :docstage: 60
      :docsubstage: 60
      :mn-document-class: oiml-cs
      :mn-output-extensions: xml,html
      :local-cache-only:

      .Foreword

      The Management Committee prepared this document.

      == Scope

      This document covers appeals and/or complaints.

      == Appeals

      An appeal includes:

      . the decision
      . the reasons for the appeal.

      NOTE: The Board may ask for clarification.

      [bibliography]
      == References

      * [[[rules,local-rules]]], Appeals procedure
    ADOC
  end
end
