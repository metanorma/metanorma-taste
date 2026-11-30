# frozen_string_literal: true

require "isodoc-i18n"
require "yaml"

RSpec.describe IsoDoc::I18n do
  let(:wmo_dir) { File.expand_path("../../data/wmo", __dir__) }
  let(:dictionary) do
    config = YAML.safe_load_file(File.join(wmo_dir, "config.yaml"))
    config.fetch("base-override").fetch("filename-attributes")
      .fetch("i18n-dictionary")
  end

  it "provides the heading used by IHO to generate document history" do
    i18n = described_class.new("en", "Latn",
                               i18nyaml: File.join(wmo_dir, dictionary))
    expect(i18n.dochistory).to eq("Document History")
  end
end
