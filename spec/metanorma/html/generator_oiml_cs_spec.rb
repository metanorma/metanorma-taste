# frozen_string_literal: true

require "spec_helper"
require "metanorma-oiml"
require "metanorma/iso/document"
require "metanorma/iso/html"
require "nokogiri"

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
            <clause id="details"><fmt-title depth="2">Details</fmt-title></clause>
          </clause>
        </sections>
      </metanorma>
    XML
  end

  let(:profile) { Metanorma::Html::LabelProfile.path_for("oiml-cs") }
  let(:renderer) { described_class.renderer_for(document).new }
  let(:page) do
    html = renderer.generate_full_document(document, labeller_profile: profile)
    Nokogiri::HTML(html)
  end

  it "shows the OIML-CS mark and publisher", :aggregate_failures do
    expect(page.at_css('[aria-label="OIML-CS logo"] svg')).not_to be_nil
    expect(page.at_css(".cover-publisher").text)
      .to eq("OIML Certification System")
    expect(page.at_css(".cover-doc-id").text).to eq("OIML-CS PD-01")
  end

  it "places the copyright notice in the introduction" do
    expect(page.at_css(".theme-intro").text).to include("Contact BIML")
  end

  it "inherits ISO clause and subclause labels", :aggregate_failures do
    labeller = Metanorma::Html::Labeller.new(profile, root: document)
    expect(labeller.label_for_id("scope").value).to eq("Clause 1")
    expect(labeller.label_for_id("details").value).to eq("1.1")
  end
end
