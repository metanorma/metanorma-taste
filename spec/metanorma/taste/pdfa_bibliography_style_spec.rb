# frozen_string_literal: true

require_relative "../../spec_helper"
require "metanorma/taste/base"

RSpec.describe "PDFA bibliography style configuration" do
  let(:dir) { File.expand_path("../../../data/pdfa", __dir__) }
  let(:config) do
    Metanorma::Taste::TasteConfig.from_yaml(
      File.read(File.join(dir, "config.yaml")),
    )
  end
  let(:base) do
    Metanorma::Taste::Base.new(:pdfa, config, directory: dir)
  end

  it "passes the CitationStyle and the display-text label to the document" do
    _, overrides = base.build_all_attribute_overrides([])
    expect(overrides).to include(
      ":relaton-render-config: #{File.join(dir, 'relaton-render-config.yaml')}",
    )
    expect(overrides).to include(":biblio-tag-display: true")
  end

  it "declares a CitationStyle instance that cites standards by title" do
    yaml = YAML.load_file(File.join(dir, "relaton-render-config.yaml"))
    expect(yaml["name"]).to include("PDF Association")
    expect(yaml["extends"]).to eq "author-date"
    expect(yaml["types"]).to eq("standard" => "report")
    report = yaml["perType"].find { |t| t["type"] == "report" }
    expect(report["template"]).not_to include("numeration")
    expect(report["template"]).not_to include("identifier")
  end
end
