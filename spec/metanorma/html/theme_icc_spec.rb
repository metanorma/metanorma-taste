# frozen_string_literal: true

require "spec_helper"
require "metanorma/document"
require "metanorma/html"
require "nokogiri"

RSpec.describe Metanorma::Html::Theme do
  let(:theme) { described_class.load("icc") }
  let(:css) { theme.to_css }

  let(:logo) do
    renderer = Metanorma::Html::StandardRenderer.new
    allow(renderer).to receive(:theme).and_return(theme)
    html = renderer.render_liquid(theme.cover_template,
                                  "publisher_name" => theme.publisher_name)
    Nokogiri::HTML.fragment(html).at_css(".cover-logo")
  end

  def shape_styles(doc)
    doc.css("path, polygon, polyline").map { |node| node["style"] }
  end

  it "labels the mark with the publisher name" do
    expect(logo["aria-label"]).to eq("International Color Consortium")
  end

  it "shows the full ICC mark" do
    asset = Nokogiri::XML(File.read(theme.resolve_asset("icc-full.svg")))
    expect(shape_styles(logo)).to eq(shape_styles(asset.remove_namespaces!))
  end

  it "sizes the mark on a white plate" do
    expect(css).to include("background: #fff;", "max-width: none;")
  end

  it "keeps the title white on screen" do
    expect(css).to match(
      /@media screen \{\s*\.title-section \.cover-title \{ color: #fff; \}/,
    )
  end
end
