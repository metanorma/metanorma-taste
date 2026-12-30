# frozen_string_literal: true

require "spec_helper"
require "asciidoctor"

RSpec.describe Metanorma::TasteRegister do
  let(:config) { described_class.get_config(:"oiml-cs") }

  it "links both OIML-CS contact addresses", :aggregate_failures do
    filename = config.base_override.filename_attributes.copyright_notice
    path = File.join(config.directory, filename)
    html = Asciidoctor.convert(File.read(path, encoding: "utf-8"), safe: :safe)

    expect(html.scan('href="mailto:biml@oiml.org"').size).to eq(2)
    expect(html).not_to include("link:mailto")
  end
end
