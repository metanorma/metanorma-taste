# frozen_string_literal: true

require "spec_helper"
require "asciidoctor"

RSpec.describe Metanorma::TasteRegister do
  let(:config) { described_class.get_config(:"oiml-cs") }

  it "keeps an explicit validation policy on an OIML-CS document" do
    policy = ":validation-config: local.yaml"
    attrs = [":doctype: procedural-document", policy]
    described_class.get(:"oiml-cs").process_input_adoc_overrides(attrs, {})
    expect(attrs.grep(/^:validation-config:/)).to eq([policy])
  end

  it "links both OIML-CS contact addresses", :aggregate_failures do
    filename = config.base_override.filename_attributes.copyright_notice
    path = File.join(config.directory, filename)
    html = Asciidoctor.convert(File.read(path, encoding: "utf-8"), safe: :safe)

    expect(html.scan('href="mailto:biml@oiml.org"').size).to eq(2)
    expect(html).not_to include("link:mailto")
  end
end
