# frozen_string_literal: true

require "spec_helper"
require "metanorma"
require "json"
require "nokogiri"
require "tmpdir"

RSpec.describe Metanorma::Compile do
  it "renders OIML-CS procedures with ISO warnings", :aggregate_failures do
    Dir.mktmpdir do |dir|
      expect { compile_procedure(dir) }.not_to raise_error
      expect(warning_ids(dir)).to include(*%w[ISO_30 ISO_127 ISO_132 ISO_139])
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

  def pdf_cover_names
    path = File.expand_path("../../data/oiml-cs/oiml.xsl", __dir__)
    stylesheet = Nokogiri::XML(File.read(path))
    cover = stylesheet.at_xpath("//xsl:template[@name='cover-page']")
    titles = cover.xpath(".//xsl:call-template[@name='insert_oiml_title']")
    titles.map { |title| title.xpath("xsl:with-param").map(&:text) }
  end

  def expect_oiml_cs_branding(dir)
    page = Nokogiri::HTML(File.read(File.join(dir, "document.html")))
    expect(page.at_css(".cover-publisher")&.text)
      .to eq("OIML Certification System")
    expect(page.at_css('[aria-label="OIML-CS logo"] svg')).not_to be_nil
  end

  def compile_procedure(dir)
    path = File.join(dir, "document.adoc")
    File.write(path, procedure)
    described_class.new.compile(
      path, type: "oiml-cs", extension_keys: %i[xml html], agree_to_terms: true
    )
  end

  def warning_ids(dir)
    report = JSON.parse(File.read(File.join(dir, "document.diagnostics.json")))
    report.fetch("diagnostics").filter_map do |entry|
      entry["rule_id"] if entry["policy"] == "warning"
    end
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
