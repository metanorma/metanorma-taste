# frozen_string_literal: true

require "spec_helper"
require "metanorma/document"
require "metanorma/html"
require "nokogiri"

RSpec.describe "the MBx-IF HTML theme" do # rubocop:disable RSpec/DescribeClass
  def theme
    Metanorma::Html::Theme.load("mbxif")
  end

  def page
    step = Metanorma::Mirror::Output::Pipeline::Steps::ParseXml.new
    document = step.flavor_class("ribose").from_xml(<<~XML)
      <metanorma xmlns="https://www.metanorma.org/ns/standoc" type="presentation" flavor="ribose">
        <bibdata type="standard"><title language="en" type="main">Sample</title></bibdata>
        <sections><clause id="c1"><p id="p1">Text</p></clause></sections>
      </metanorma>
    XML
    Nokogiri::HTML(Metanorma::Html::Generator.generate(document, theme: theme))
  end

  def mark_counts
    html = page
    [".title-section .cover-logo svg",
     ".doc-header .brand-logo-color-light svg",
     ".doc-header .brand-logo-color-dark svg"]
      .map { |selector| html.css(selector).size }
  end

  it "shows the MBx-IF mark on the cover and in the light and dark header" do
    expect(mark_counts).to eq([1, 1, 1])
  end

  it "keeps the inline cover mark the same as the logo asset" do
    partial = theme.resolve_template("_mbxif-logo.html.liquid")
    asset = File.read(theme.resolve_asset("mbxif-logos_mbxif.svg"),
                      encoding: "UTF-8")

    expect(File.read(partial, encoding: "UTF-8"))
      .to eq(asset.sub(/\A<\?xml.*?\?>/, ""))
  end

  it "takes its header and cover colours from the MBx-IF mark" do
    expect([theme.primary, theme.header_background, theme.cover_background])
      .to all(eq("#343434"))
  end

  it "leaves none of the Ribose purple in the stylesheet" do
    expect(theme.to_css)
      .not_to match(/#2d1b69|#7c3aed|#5b21b6|#1a0e3e|124,58,237/)
  end
end
