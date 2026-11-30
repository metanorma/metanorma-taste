# frozen_string_literal: true

require "kaleidl"

DATA_DIR = File.expand_path("../../../data", __dir__)

RSpec.describe "the taste LADL label profiles" do
  # The placement ruling (metanorma-document#215, item 5): each taste's
  # label style profile lives at data/<taste>/<taste>_label_style.lml,
  # following the IALA exemplar (metanorma-taste#318).
  {
    "csa" => "CsaTaste Label Style",
    "dsa" => "DsaTaste Label Style",
    "elf" => "ElfTaste Label Style",
    "enosema" => "EnosemaTaste Label Style",
    "swf" => "SwfTaste Label Style",
    "wmo" => "WmoTaste Label Style",
  }.each do |taste, style_name|
    it "loads data/#{taste}/#{taste}_label_style.lml" do
      profile = Kaleidl.load_profile(
        File.join(DATA_DIR, taste, "#{taste}_label_style.lml")
      )
      expect(profile.style.name).to eq(style_name)
      expect(profile.labeller_names).not_to be_empty
    end
  end
end
