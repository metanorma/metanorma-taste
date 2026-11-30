# frozen_string_literal: true

require "isodoc-i18n"
require "yaml"

RSpec.describe IsoDoc::I18n, "with the WMO taste dictionary" do
  it "provides the heading used by IHO to generate document history" do
    wmo_dir = File.expand_path("../../../data/wmo", __dir__)
    config = YAML.safe_load_file(File.join(wmo_dir, "config.yaml"))
    dictionary = config.fetch("base-override").fetch("filename-attributes")
      .fetch("i18n-dictionary")
    i18n = described_class.new("en", "Latn",
                               i18nyaml: File.join(wmo_dir, dictionary))

    expect(i18n.dochistory).to eq("Document History")
  end
end
