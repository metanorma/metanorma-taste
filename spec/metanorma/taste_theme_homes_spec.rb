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
  %w[iala icc jcgm mbxif dsa].each do |taste|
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

  it "skips in-flight homes that carry no templates yet" do
    # data/wmo/theme.yaml exists but the WMO templates still live
    # engine-side: the home is incomplete and must not preempt the
    # engine-hosted theme.
    homes = Metanorma::Html::Theme.single_theme_dirs.map do |dir|
      File.basename(dir)
    end
    expect(homes).not_to include("wmo")
  end
end
