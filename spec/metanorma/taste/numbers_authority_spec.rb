require_relative "../../spec_helper"
require "metanorma/taste/base"

RSpec.describe Metanorma::Taste::Base do
  describe "#build_all_attribute_overrides (number authority)" do
    let(:test_directory) { "/path/to/test/directory" }
    let(:config) { Metanorma::Taste::TasteConfig.from_yaml(yaml_config) }
    let(:base) { described_class.new(:test, config, directory: test_directory) }
    let(:attrs) { [":doctype: standard", ":title: T"] }
    let(:override_attrs) { base.build_all_attribute_overrides(attrs).last }

    context "without a numbers section" do
      let(:yaml_config) do
        <<~YAML
          flavor: test
          owner: Test Organization
          base-flavor: iso
        YAML
      end

      it "defaults the authority to ISO 80000-1" do
        expect(override_attrs).to include(":number-authority: iso-80000-1")
      end
    end

    context "with a numbers section" do
      let(:yaml_config) do
        <<~YAML
          flavor: test
          owner: Test Organization
          base-flavor: iso
          base-override:
            numbers:
              authority: iso-2533
              format: iso-5
        YAML
      end

      it "emits the configured authority and named format" do
        expect(override_attrs).to include(":number-authority: iso-2533",
                                          ":number-authority-format: iso-5")
      end
    end

    context "when the document sets its own authority" do
      let(:yaml_config) do
        <<~YAML
          flavor: test
          owner: Test Organization
          base-flavor: iso
        YAML
      end
      let(:attrs) { [":doctype: standard", ":number-authority: itu"] }

      it "keeps the document's value" do
        expect(override_attrs).not_to include(":number-authority: iso-80000-1")
      end
    end
  end
end
