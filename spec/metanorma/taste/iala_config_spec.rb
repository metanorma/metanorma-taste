# frozen_string_literal: true

require "spec_helper"

RSpec.describe "IALA taste config" do
  subject(:taste) { Metanorma::TasteRegister.get("iala") }

  it "includes PDF in its output extensions" do
    extensions = taste.config.base_override.value_attributes.output_extensions

    expect(extensions.split(",")).to include("pdf")
  end

  it "uses the shipped IALA PDF stylesheet override" do
    stylesheet = taste.config.base_override.filename_attributes
      .pdfstylesheet_override

    expect(stylesheet).to eq("iala.xsl")
    expect(File).to be_file(File.expand_path(stylesheet, taste.directory))
  end
end
