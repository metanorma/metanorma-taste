# frozen_string_literal: true

require "asciidoctor"

RSpec.describe "the OIML-CS taste boilerplate" do
  it "renders both contact e-mail addresses as links, with no raw markup" do
    path = File.expand_path("../../../data/oiml-cs/copyright.adoc", __dir__)
    html = Asciidoctor.convert(File.read(path, encoding: "utf-8"), safe: :safe)

    expect(html.scan('href="mailto:biml@oiml.org"').size).to eq(2)
    expect(html).not_to include("link:mailto")
  end
end
