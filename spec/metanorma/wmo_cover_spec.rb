# frozen_string_literal: true

require "spec_helper"
require "metanorma/html"
require "metanorma/standoc"
require "metanorma/document"
require "metanorma/iso/document"
require "metanorma/iho/document"
require "metanorma/iho/html/renderer"
require "nokogiri"

RSpec.describe "WMO HTML cover" do
  def cover(edition: '<edition language="">2</edition>')
    document = Metanorma::Iho::Document::Root.from_xml(<<~XML)
      <metanorma xmlns="https://www.metanorma.org/ns/standoc" type="presentation">
        <bibdata><title language="en" type="main">Doc</title><language>en</language>
          #{edition}
          <copyright><from>
            2014
          </from></copyright></bibdata>
        <sections><clause id="c"><title>C</title><p>Text</p></clause></sections>
      </metanorma>
    XML
    html = Metanorma::Iho::Html::Renderer.new.generate_full_document(
      document, theme: Metanorma::Html::Theme.load("wmo")
    )
    Nokogiri::HTML(html)
  end

  it "carries the arcs, the edition line and the wordmark" do
    page = cover
    arcs = page.css(".title-section .wmo-cover-arcs svg path")
    expect(arcs.map { |path| path["d"] }).to all(match(/\AM[-\d].* C\d/))
    expect(arcs.size).to eq(5)
    expect(page.at_css(".title-section .cover-edition")&.text)
      .to eq("2014 edition")
    # below the green field, as on the old cover
    expect(page.at_css(".title-section + .wmo-wordmark")&.text)
      .to eq("WEATHER CLIMATE WATER")
  end

  it "styles the page so the arcs show, inside the cover" do
    css = cover.css("style").map(&:text).join
    expect(css)
      .to include(".title-section { position: relative; overflow: hidden;")
    expect(css).to include(".title-section > .wmo-cover-arcs { display: block;")
    # the engine's link blue is unreadable on the green field
    expect(css).to include(".title-section a { color: inherit;")
    expect(css).to include(".title-section :is(blockquote, blockquote p) {")
    # sepia and oled give note boxes a background of their own
    expect(css).to include("section.title-section :is(.note-block, .quote, " \
                           ".example, .admonition) { background: none; }")
    # the old cover printed its arcs and green field too
    expect(Metanorma::Html::Theme.load("wmo").extra_css)
      .not_to include("@media screen")
    expect(css).to include("print-color-adjust: exact;")
    expect(css).to include(".title-section :is(.cover-doc-id, .cover-date, " \
                           ".cover-stage p) { color: inherit; }")
    expect(css).to include(".title-section a:focus-visible { " \
                           "outline-color: currentColor; }")
    # the green field itself
    expect(css).to include("box-sizing: border-box; min-height: 600px; " \
                           "padding: 3em clamp(2em, 5vw, 4em); " \
                           "background: var(--mn-cover-bg); color: #fff;")
    expect(css.scan(/--mn-cover-bg:\s*([^;]+);/).last)
      .to eq([Metanorma::Html::Theme.load("wmo").cover_background])
  end

  it "keeps the white text readable over the field and every arc" do
    theme = Metanorma::Html::Theme.load("wmo")
    arcs = cover.css(".wmo-cover-arcs path")
    theme.cover_background.scan(/#\h{6}/).each do |stop|
      strokes, fills = arcs.partition { |arc| arc["stroke"] }
      field = fills.reduce(rgb(stop)) do |under, arc|
        blend(arc["fill"], arc["opacity"], under)
      end
      lines = strokes.map do |arc|
        blend(arc["stroke"], arc["stroke-opacity"], field)
      end
      [rgb(stop), field, *lines].each do |colour|
        expect(contrast_with_white(colour)).to be >= 4.5
      end
    end
  end

  def rgb(hex)
    hex.delete("#").scan(/../).map(&:hex)
  end

  def blend(hex, opacity, under)
    alpha = Float(opacity || 1)
    rgb(hex).zip(under).map { |top, low| (top * alpha) + (low * (1 - alpha)) }
  end

  # WCAG 2 relative luminance
  def contrast_with_white(colour)
    linear = colour.map do |channel|
      value = channel / 255.0
      value <= 0.04045 ? value / 12.92 : ((value + 0.055) / 1.055)**2.4
    end
    1.05 / (linear.zip([0.2126, 0.7152, 0.0722]).sum { |c, w| c * w } + 0.05)
  end

  it "keeps the edition line beside a localised edition, in either order" do
    plain = '<edition language="">2</edition>'
    localised = '<edition language="en">second edition</edition>'
    [plain + localised, localised + plain].each do |edition|
      expect(cover(edition: edition).at_css(".cover-edition")&.text)
        .to eq("2014 edition")
    end
  end

  it "has no edition line without an unlocalised edition" do
    ["", '<edition language="en">second</edition>'].each do |edition|
      expect(cover(edition: edition).at_css(".cover-edition")).to be_nil
    end
  end
end
