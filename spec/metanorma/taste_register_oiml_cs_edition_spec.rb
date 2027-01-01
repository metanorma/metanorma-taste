# frozen_string_literal: true

require "spec_helper"
require "nokogiri"

RSpec.describe Metanorma::TasteRegister do
  let(:label) do
    taste = described_class.get(:"oiml-cs")
    path = taste.send(:file_path_for, :pdfstylesheet_override)
    stylesheet = Nokogiri::XML(File.read(path))
    stylesheet.at_xpath("//xsl:template[@name='get_edition']/xsl:value-of")
  end

  let(:document) do
    Nokogiri::XML(<<~XML)
      <metanorma xmlns="https://www.metanorma.org/ns/standoc">
        <bibdata>
          <edition language="">2024</edition>
          <edition language="en">two thousand twenty-fourth edition</edition>
          <version>2025-08-26</version>
        </bibdata>
      </metanorma>
    XML
  end

  it "uses the supplied edition on the OIML-CS PDF cover, spine and header" do
    result = document.xpath(label["select"], label.namespaces,
                            { "curr_lang_1st_letter" => "E" })
    expect(result).to eq("2024 (E)")
  end
end
