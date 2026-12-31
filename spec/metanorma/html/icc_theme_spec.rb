# frozen_string_literal: true

require "spec_helper"
require "metanorma/document"
require "metanorma/html"
require "nokogiri"

RSpec.describe "the ICC theme cover" do
  let(:theme) { Metanorma::Html::Theme.load("icc") }

  it "shows the ICC mark in place of the publisher line" do
    renderer = Metanorma::Html::StandardRenderer.new
    allow(renderer).to receive(:theme).and_return(theme)
    cover = Nokogiri::HTML.fragment(
      renderer.render_liquid(theme.cover_template,
                             "publisher_name" => theme.publisher_name),
    )
    asset = Nokogiri::XML(File.read(theme.resolve_asset("icc-full.svg")))
    shapes = lambda do |doc|
      doc.css("path, polygon, polyline").map { |n| n["style"] }
    end

    expect(cover.at_css(".cover-logo")["aria-label"])
      .to eq("International Color Consortium")
    expect(shapes.call(cover.css(".cover-logo")))
      .to eq(shapes.call(asset.remove_namespaces!))
  end

  it "sizes the mark on a white plate and keeps the title white on screen" do
    css = theme.to_css

    expect(css).to include("background: #fff;", "max-width: none;")
    expect(css).to match(
      /@media screen \{\s*\.title-section \.cover-title \{ color: #fff; \}/,
    )
  end
end
