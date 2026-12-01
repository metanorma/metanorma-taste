# frozen_string_literal: true

require "spec_helper"
require "metanorma/html"
require "fileutils"

# The complete taste theme homes (metanorma-document#219): each theme
# resolves to the taste's own data dir ahead of any engine-hosted copy,
# and every declared template, asset and record file exists on disk.
# metanorma-taste registers the homes at boot, so plain Theme.load hits
# them.
RSpec.describe "taste theme homes" do
  %w[iala icc jcgm mbxif dsa oiml pdfa wmo].each do |taste|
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

  it "leaves no in-flight homes: every data-dir theme.yaml is complete" do
    # A data dir carrying theme.yaml without templates/ is an in-flight
    # home: the boot guard skips it so the engine-hosted theme stays
    # authoritative. Every theme.yaml-bearing home now carries its
    # templates (the oiml, pdfa and wmo homes were completed by the
    # metanorma-document#219 strip), so the guard registers all of them.
    incomplete = Dir[File.join(__dir__, "../../../data/*/theme.yaml")]
      .filter_map do |yaml|
        dir = File.expand_path(File.dirname(yaml))
        next if Metanorma::Html::Theme.single_theme_dirs.include?(dir)

        File.basename(dir)
      end
    expect(incomplete).to eq([])
  end
end
