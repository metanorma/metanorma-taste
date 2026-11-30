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

  let(:records) { theme.fetch("logos") }
  let(:slots) { theme.fetch("logo_slots") }

  # The published records schema (ThemeLogo/ThemeLogoSlot,
  # metanorma-document 0.5.21) rejects the retired hash keys outright
  # ("Unknown theme key"): language coverage is declared per-record
  # through the lang dimension, never through a theme-level list.
  it "carries the schema-independent theme keys" do
    expect(theme.fetch("extends")).to eq("iho")
    expect(theme.fetch("publishers")).to eq(["WMO"])
    expect(theme.fetch("publisher_name"))
      .to eq("World Meteorological Organization")
    expect(theme.keys & %w[logos_light logos_dark header_logos
                           logo_languages]).to be_empty
  end

  it "declares records only for real publishers, and every publisher has one" do
    publishers = theme.fetch("publishers")
    expect(publishers).not_to be_empty
    expect(records.map { |r| r.fetch("publisher") } - publishers).to be_empty
    expect(publishers - records.map { |r| r.fetch("publisher") }).to be_empty
  end

  it "covers every declared (publisher x use x style x lang) combo exactly once" do
    keys = records.map do |record|
      [record["publisher"], record["use"], record["style"], record["lang"]]
    end
    expect(keys.uniq.size).to eq(keys.size)
  end

  it "has an existing asset file for every record" do
    missing = records.filter_map do |record|
      path = File.join(assets_dir, record.fetch("file"))
      path unless File.exist?(path)
    end
    expect(missing).to be_empty
  end

  it "resolves every logo_slots entry to a record's (use x style)" do
    dead = slots.reject do |entry|
      records.any? do |record|
        [record["use"], record["style"]] ==
          [entry.fetch("use"), entry.fetch("style")]
      end
    end
    expect(dead.map { |s| [s["slot"], s["use"], s["style"]] }).to be_empty
  end

  # Derived filename convention (logo-contract wave):
  # <org>-logo[-<qualifier>...].svg — org token first, `logo` token
  # mandatory, lowercase kebab, language token last. The legacy
  # logo-wmo.svg / logo-wmo-emblem.svg names put the org after the logo
  # token and retired on this asset touch.
  it "names every record file after the derived convention" do
    violations = records.map { |r| r.fetch("file") }
      .grep_v(/\A[a-z0-9]+[-_](?:logo|logos)(?:[-_][a-z0-9]+)*\.svg\z/)
    expect(violations).to be_empty
  end

  # Language dimension (metanorma-taste#346 audit, 2026-11-30): WMO
  # publishes in EN/FR/ES, but language-keyed WMO marks exist in no
  # canonical home — this taste's assets, the engine's
  # data/themes/wmo/assets/ (the same two marks), the
  # metanorma/wmo-brand-assets repo (README-only seed), the
  # mn-samples-wmo corpus (all reference PDFs EN-suffixed; the official
  # S-411 2014 cover shows the language-neutral emblem in the JCOMM
  # co-publication block), and the metanorma org repo census (no further
  # WMO asset homes). The honest coverage: the cover lockup is authored
  # for English (its wordmark is the English organization name, rendered
  # as paths) so its record carries lang: en; the header emblem is
  # text-free and language-independent so its record omits lang and
  # covers every document language. Nothing is fabricated: fr/es records
  # land here only when WMO ships the marks.
  it "declares the audited language coverage per record" do
    cover = records.find { |r| r["use"] == "cover" }
    header = records.find { |r| r["use"] == "header" }
    expect(cover.fetch("lang")).to eq("en")
    expect(header.key?("lang")).to be(false)
    expect(records.map { |r| r["lang"] }).to eq(%w[en] + [nil])
    expect(records.map { |r| r["lang"] } & %w[fr es]).to be_empty
  end

  it "uses the derived-convention filenames for both marks" do
    expect(Dir.children(assets_dir).sort)
      .to eq(%w[wmo-logo-emblem.svg wmo-logo.svg])
    %w[wmo-logo.svg wmo-logo-emblem.svg].each do |filename|
      content = File.read(File.join(assets_dir, filename))
      expect(content).to include("<svg")
      expect(content.size).to be > 100
    end
  end

  it "keeps the lockup and the emblem as distinct marks" do
    lockup = File.binread(File.join(assets_dir, "wmo-logo.svg"))
    emblem = File.binread(File.join(assets_dir, "wmo-logo-emblem.svg"))
    expect(lockup).not_to eq(emblem)
  end

  it "resolves the publisher-logo the wmo config feeds to bibdata" do
    filename = config.dig("base-override", "filename-attributes", "publisher-logo")
    expect(filename).to eq("wmo-logo.svg")
    expect(File).to exist(File.join(wmo_dir, filename))
  end
end
