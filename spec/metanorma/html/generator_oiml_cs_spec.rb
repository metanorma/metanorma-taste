# frozen_string_literal: true

require "spec_helper"
require "metanorma-iso"
require "metanorma/iso/document"
require "metanorma/iso/html"
require "nokogiri"
require "yaml"

RSpec.describe Metanorma::Html::Generator do
  let(:document) do
    Metanorma::Iso::Document::Root.from_xml(<<~XML)
      <metanorma xmlns="https://www.metanorma.org/ns/standoc" type="presentation" flavor="iso">
        <bibdata type="standard">
          <title language="en" type="main">Certification rules</title>
          <docidentifier primary="true" type="ISO">OIML-CS PD-01</docidentifier>
          <contributor><role type="author"/><organization>
            <name>OIML Certification System</name><abbreviation>OIML-CS</abbreviation>
          </organization></contributor>
          <language>en</language>
        </bibdata>
        <boilerplate>
          <copyright-statement><clause><p>Contact BIML</p></clause></copyright-statement>
        </boilerplate>
        <sections>
          <clause id="scope" type="scope"><fmt-title depth="1">Scope</fmt-title>
            <example id="appeal"><p>An appeal.</p></example>
            <clause id="details"><fmt-title depth="2">Details</fmt-title></clause>
          </clause>
        </sections>
      </metanorma>
    XML
  end

  let(:profile) { Metanorma::Html::LabelProfile.path_for("oiml-cs") }
  let(:labeller) do
    labels = YAML.safe_load_file(File.join(File.dirname(profile), "i18n.yaml"))
    Metanorma::Html::Labeller.new(
      profile, root: document, labels: labels.slice("note", "example")
    )
  end
  let(:renderer) { described_class.renderer_for(document).new }
  let(:page) do
    html = renderer.generate_full_document(document, labeller_profile: profile)
    Nokogiri::HTML(html)
  end

  it "shows both OIML-CS header marks", :aggregate_failures do
    %w[light dark].each do |style|
      selector = %(.brand-logo-color-#{style}[aria-label="OIML-CS logo"] svg)
      expect(page.at_css(selector)).not_to be_nil
    end
  end

  it "shows the OIML-CS publisher and identifier", :aggregate_failures do
    expect(page.at_css(".cover-publisher").text)
      .to eq("OIML Certification System")
    expect(page.at_css(".cover-doc-id").text).to eq("OIML-CS PD-01")
  end

  it "places the copyright notice in the introduction" do
    expect(page.at_css(".theme-intro").text).to include("Contact BIML")
  end

  it "inherits ISO clause and subclause labels", :aggregate_failures do
    expect(labeller.label_for_id("scope").value).to eq("Clause 1")
    expect(labeller.label_for_id("details").value).to eq("1.1")
  end

  it "uses OIML-CS wording for example cross-references" do
    expect(labeller.label_for_id("appeal").global_value)
      .to eq("Clause 1, Example")
  end
end
