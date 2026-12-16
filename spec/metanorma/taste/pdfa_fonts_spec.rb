# frozen_string_literal: true

require "spec_helper"
require "metanorma/html"

# metanorma-pdfa#139: the PDFA theme must request the fonts it actually
# uses (Source Sans 3 / Source Code Pro) at the full weights provisioned
# by the taste config, not JetBrains Mono or a partial weight set.
RSpec.describe "PDFA theme fonts" do
  let(:theme) { Metanorma::Html::Theme.load("pdfa") }

  it "requests Source Code Pro, not JetBrains Mono" do
    expect(theme.font_url).to include("Source+Sans+3")
    expect(theme.font_url).to include("Source+Code+Pro")
    expect(theme.font_url).not_to include("JetBrains+Mono")
  end

  it "requests the full Source Sans 3 and Source Code Pro weight ranges" do
    sans = theme.font_url[/Source\+Sans\+3[^&]*/]
    mono = theme.font_url[/Source\+Code\+Pro[^&]*/]
    %w[200 300 400 500 600 700 800 900].each do |weight|
      expect(sans).to include("0,#{weight}")
      expect(mono).to include(weight)
    end
  end
end
