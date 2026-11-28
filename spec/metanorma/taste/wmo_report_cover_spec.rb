# frozen_string_literal: true

require "yaml"

RSpec.describe "WMO report cover body" do
  # The constituent-body report covers (WMO-No. 1403 convention) draw
  # the whole cover body — mid-page title block, chip strip, tagline,
  # blue logotype, WMO-No. — through one shared template, called by
  # both the cover page and the title page (identical bodies on the
  # Pantone field and on white). The suite asserts the wiring
  # structurally: the end-to-end rendering is verified against the
  # printed reference in the render proofs.
  subject(:xsl) do
    File.read(File.expand_path("../../../data/wmo/wmo.xsl", __dir__))
  end

  subject(:config) do
    YAML.safe_load(
      File.read(File.expand_path("../../../data/wmo/config.yaml", __dir__)),
      permitted_classes: [Date, Time, DateTime], aliases: true,
    )
  end

  it "draws the report body through one shared template" do
    expect(xsl).to include(%(template name="wmo_report_cover_body">))
  end

  it "calls the shared body from both the cover and the title page" do
    expect(xsl.scan("wmo_report_cover_body").size).to be >= 3
    expect(xsl).to include('<xsl:with-param name="dx" select="-28"/>')
    expect(xsl).to include('<xsl:with-param name="dy" select="-24"/>')
  end

  it "keeps the dark text ink distinct from the blue logotype ink" do
    expect(xsl).to include(%(variable name="wmo_cover_text_ink">))
    expect(xsl).to include("#231f20")
  end

  it "carries the report line content through presentation metadata" do
    %w[wmo-report-subtitle wmo-report-city
       wmo-report-date-from wmo-report-date-to wmo-report-date].each do |key|
      expect(xsl).to include("mn:#{key}")
    end
  end

  it "spells out the month names for the date lines" do
    expect(xsl).to include(%(template name="wmo_report_date_long">))
    expect(xsl).to include("&#8211;")
  end

  it "injects the report cover classes per doctype" do
    report_doctypes = config.fetch("doctypes").select do |dt|
      dt["taste"].end_with?("-report")
    end
    expect(report_doctypes.map { |dt| dt["taste"] })
      .to eq(%w[ec-report congress-report ra-report tc-report])
    report_doctypes.each do |dt|
      expect(dt.dig("override-attributes", 0)).to have_key("presentation-metadata-wmo-cover-class")
    end
  end
end
