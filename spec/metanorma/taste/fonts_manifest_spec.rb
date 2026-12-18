require_relative "../../spec_helper"

RSpec.describe Metanorma::Taste::BaseOverride do
  describe "fonts-manifest" do
    let(:yaml) do
      <<~YAML
        base-override:
          fonts-manifest:
            Source Sans 3: [400, 600]
            STIX Two Math:
      YAML
    end

    it "reads each family with the weights asked of it, nil for the default set" do
      override = Metanorma::Taste::TasteConfig.from_yaml(yaml).base_override

      expect(override.fonts_manifest)
        .to eq("Source Sans 3" => [400, 600], "STIX Two Math" => nil)
    end

    it "writes the declaration back as it was read" do
      config = Metanorma::Taste::TasteConfig.from_yaml(yaml)

      reread = Metanorma::Taste::TasteConfig.from_yaml(config.to_yaml)
      expect(reread.base_override.fonts_manifest)
        .to eq(config.base_override.fonts_manifest)
    end

    it "is absent when the config declares none" do
      expect(described_class.from_yaml("doc-engine: uniword").fonts_manifest).to be_nil
    end
  end
end

RSpec.describe Metanorma::TasteRegister do
  describe ".fonts_manifest" do
    it "is {} for a taste that declares no fonts-manifest" do
      expect(described_class.fonts_manifest(:enosema)).to eq({})
    end

    it "carries the families and weights a taste declares" do
      expect(described_class.fonts_manifest(:"oiml-cs")).to eq("Jost" => [300, 400, 600])
    end

    it "carries the weights a taste asks of a family the formula cannot reach" do
      expect(described_class.fonts_manifest(:swf)).to eq("Nacelle" => [300, 400, 600])
    end

    it "is {} for a name that is not a taste" do
      expect(described_class.fonts_manifest(:ribose)).to eq({})
    end
  end
end
