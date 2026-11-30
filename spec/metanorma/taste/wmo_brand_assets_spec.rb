# frozen_string_literal: true

require "yaml"

RSpec.describe "WMO brand assets" do
  # Owner ruling (metanorma-taste#344, 2026-11-30): the WMO marks live in
  # the taste, public — data/wmo/ is their canonical home, and every logo
  # file the theme references must exist on disk (real files, no
  # doubles). wmo-brand-assets is the source of record; the taste
  # carries the working copies.
  let(:data_dir) { File.join(__dir__, "..", "..", "..", "data") }
  let(:wmo_dir) { File.join(data_dir, "wmo") }
  let(:assets_dir) { File.join(wmo_dir, "assets") }

  subject(:theme) do
    YAML.safe_load(File.read(File.join(wmo_dir, "theme.yaml")))
  end

  let(:config) do
    YAML.safe_load(File.read(File.join(wmo_dir, "config.yaml")))
  end

  it "carries the schema-independent theme keys" do
    expect(theme.fetch("extends")).to eq("iho")
    expect(theme.fetch("publishers")).to eq(["WMO"])
    expect(theme.fetch("publisher_name"))
      .to eq("World Meteorological Organization")
    # The logo maps are not declared here: the three-hash
    # logos_light/logos_dark/header_logos shape is cancelled for a
    # records collection on Theme landing through the logo-contract
    # work; the engine's data/themes/wmo/theme.yaml keeps rendering the
    # current maps until that lands.
    expect(theme.keys & %w[logos_light logos_dark header_logos])
      .to be_empty
  end

  # The mark set is a single non-language-keyed pair: the full lockup
  # (the official bilingual EN/FR wordmark rendered as paths) and the
  # language-neutral emblem. WMO publishes in EN/FR/ES, but the source
  # ships no per-language variants, so the files land as-is (IHO's
  # iho-logo_iho-{en,es,fr}.svg pattern does not apply). The bw
  # inner-cover mark the inner cover slot consumes is a GAP — it exists
  # in no canonical home — so exactly this pair is placed, nothing
  # generated or substituted; when the bw mark arrives, it lands here
  # and the records schema's { use: inner-cover, style: bw } entry
  # names it.
  it "ships the lockup and the emblem marks as real SVG files" do
    expect(Dir.children(assets_dir).sort)
      .to eq(%w[logo-wmo-emblem.svg logo-wmo.svg])
    %w[logo-wmo.svg logo-wmo-emblem.svg].each do |filename|
      content = File.read(File.join(assets_dir, filename))
      expect(content).to include("<svg")
      expect(content.size).to be > 100
    end
  end

  it "keeps the lockup and the emblem as distinct marks" do
    lockup = File.binread(File.join(assets_dir, "logo-wmo.svg"))
    emblem = File.binread(File.join(assets_dir, "logo-wmo-emblem.svg"))
    expect(lockup).not_to eq(emblem)
  end

  it "resolves the publisher-logo the wmo config feeds to bibdata" do
    filename = config.dig("base-override", "filename-attributes", "publisher-logo")
    expect(filename).to eq("logo-wmo.svg")
    expect(File).to exist(File.join(wmo_dir, filename))
  end
end
