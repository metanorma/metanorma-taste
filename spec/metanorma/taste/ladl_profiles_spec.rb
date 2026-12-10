# frozen_string_literal: true

require "kaleidl"

DATA_DIR = File.expand_path("../../../data", __dir__)

RSpec.describe "the taste LADL label profiles" do
  # The placement ruling (metanorma-document#215, item 5): each taste's
  # label style profile lives at data/<taste>/<taste>_label_style.lml,
  # following the IALA exemplar (metanorma-taste#318).
  {
    "cie" => "CieTaste Label Style",
    "csa" => "CsaTaste Label Style",
    "dsa" => "DsaTaste Label Style",
    "elf" => "ElfTaste Label Style",
    "enosema" => "EnosemaTaste Label Style",
<<<<<<< HEAD
    "evs" => "EvsTaste Label Style",
=======
    "iala" => "IALA Label Style",
>>>>>>> origin/main
    "icc" => "IccTaste Label Style",
    "jcgm" => "JcgmTaste Label Style",
    "mbxif" => "MbxifTaste Label Style",
    "oiml" => "OimlTaste Label Style",
    "oiml-cs" => "OimlCsTaste Label Style",
    "pdfa" => "PdfaTaste Label Style",
    "swf" => "SwfTaste Label Style",
    "wmo" => "WmoTaste Label Style",
  }.each do |taste, style_name|
    file = "#{taste.tr('-', '_')}_label_style.lml"
    it "loads data/#{taste}/#{file}" do
      profile = Kaleidl.load_profile(File.join(DATA_DIR, taste, file))
      style = profile["instances"].find { |i| i["type"] == "LabelStyle" }
      expect(style["properties"]["name"]).to eq(style_name)
      expect(style["properties"]["labellers"]).not_to be_empty
    end
  end
end
