# frozen_string_literal: true

require "spec_helper"
require "metanorma/html"
require "nokogiri"
require "fileutils"
# The oiml theme home lives in the metanorma-oiml gem
# (lib/metanorma/oiml/themes/oiml/, registered at gem load); the oiml-cs
# home extends it. Loading the gem registers the flavor home.
require "metanorma-oiml"

# The complete taste theme homes (metanorma-document#219): each theme
# resolves to the taste's own data dir ahead of any engine-hosted copy,
# and every declared template, asset and record file exists on disk.
# metanorma-taste registers the homes at boot, so plain Theme.load hits
# them. oiml is the exception: it is a proper flavor, so its theme home
# is the metanorma-oiml gem (lib/metanorma/oiml/themes/oiml/,
# registered at gem load) — the taste's data dir keeps only the marks
# the legacy legs consume. jcgm is the same: its theme home is the
# metanorma-jcgm gem's data/jcgm.
RSpec.describe "taste theme homes" do
  %w[icc mbxif dsa wmo csa oiml-cs swf].each do |taste|
    context taste do
      let(:theme) { Metanorma::Html::Theme.load(taste) }

      it "resolves to the taste data dir" do
        expect(theme.theme_dir)
          .to end_with(File.join("data", taste))
        expect(Metanorma::Html::Theme.single_theme_dirs)
          .to include(File.expand_path(theme.theme_dir))
      end

      it "keeps the declared slot records resolvable" do
        expect(theme.publishers).not_to be_empty
        theme.logo_slots.each do |slot|
          expect(
            theme.logos.any? do |record|
              [record.use, record.style] == [slot.use, slot.style]
            end,
          ).to be(true), "unresolvable logo_slots entry #{slot.inspect}"
        end
      end

      it "keeps every declared record file on disk" do
        theme.logos.map(&:file).each do |file|
          expect(File.file?(theme.resolve_asset(file))).to be(true),
                                                           "missing asset #{file}"
        end
      end

      it "keeps the declared templates on disk" do
        [theme.cover_template, theme.intro_template].compact.each do |tpl|
          expect(File.file?(theme.resolve_template(tpl))).to be(true)
        end
      end
    end
  end

  context "with the SWF theme" do
    let(:theme) { Metanorma::Html::Theme.load("swf") }
    let(:renderer) do
      renderer = Metanorma::Html::StandardRenderer.new
      allow(renderer).to receive(:theme).and_return(theme)
      renderer
    end
    let(:cover) do
      html = renderer.render_liquid(theme.cover_template,
                                    "publisher_name" => theme.publisher_name)
      Nokogiri::HTML.fragment(html)
    end

    it "embeds the SWF wordmark in the rendered cover" do
      asset = Nokogiri::XML(File.read(theme.resolve_asset("swf-logo.svg")))
      paths = asset.remove_namespaces!.xpath("//path/@d").map(&:value)
      expect(cover.css(".title-section svg path").map { |path| path["d"] })
        .to eq(paths)
    end

    it "keeps the wordmark on cream in Dark and OLED modes" do
      expect(theme.to_css)
        .to include(".title-section .cover-logo { background: #f0eadb; }")
    end

    it "uses the primary color for links, terms, references and footnotes" do
      css = renderer.build_styles
      %w[a a.xref dt .ref-pubid .fn-marker .footnote-label].each do |selector|
        rules = css.scan(/^#{Regexp.escape(selector)}\s*\{[^}]*\}/)
        expect(rules.join).to include("color: var(--mn-primary)")
      end
    end

    it "switches the primary text color to cream in Dark and OLED" do
      modes = ':root[data-theme="dark"], :root[data-theme="oled"]'
      rule = renderer.build_styles[/#{Regexp.escape(modes)}\s*\{[^}]*\}/]
      expect(rule).to include("--mn-primary: #f0eadb;")
    end

    it "uses the PDF palette with the SWF green accent" do
      expect(theme.to_css).to include("--mn-cover-bg: #1e191d",
                                      "--mn-primary-light: #f0eadb",
                                      "--mn-accent: #007724")
    end
  end

  context "oiml (flavor gem home)" do
    let(:theme) { Metanorma::Html::Theme.load("oiml") }

    it "resolves to the metanorma-oiml gem theme dir" do
      expect(theme.theme_dir).to end_with(
        File.join("lib", "metanorma", "oiml", "themes", "oiml"),
      )
    end

    it "keeps the declared records, assets and templates on disk" do
      expect(theme.publishers).to eq(["OIML"])
      theme.logo_slots.each do |slot|
        expect(
          theme.logos.any? do |record|
            [record.use, record.style] == [slot.use, slot.style]
          end,
        ).to be(true), "unresolvable logo_slots entry #{slot.inspect}"
      end
      theme.logos.map(&:file).each do |file|
        expect(File.file?(theme.resolve_asset(file))).to be(true),
                                                         "missing asset #{file}"
      end
      [theme.cover_template, theme.intro_template].compact.each do |tpl|
        expect(File.file?(theme.resolve_template(tpl))).to be(true)
      end
    end
  end

  it "leaves no in-flight homes: every data-dir theme.yaml is complete" do
    # A data dir carrying theme.yaml without templates/ is an in-flight
    # home: the boot guard skips it so the flavor-gem or engine-hosted
    # theme stays authoritative until its files land. Every
    # theme.yaml-bearing home now carries its templates (csa and
    # oiml-cs were completed from the engine copies; the oiml home
    # moved to the metanorma-oiml gem), so the guard registers all of
    # them.
    incomplete = Dir[File.join(__dir__, "../../../data/*/theme.yaml")]
      .filter_map do |yaml|
        dir = File.expand_path(File.dirname(yaml))
        next if Metanorma::Html::Theme.single_theme_dirs.include?(dir)

        File.basename(dir)
      end
    expect(incomplete).to eq([])
  end
end
