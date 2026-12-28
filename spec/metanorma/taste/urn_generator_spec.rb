require_relative "../../spec_helper"

RSpec.describe Metanorma::Taste::UrnGenerator do
  describe ".register and .generate" do
    after do
      described_class.registry.delete(:spec_test_gen)
    end

    it "runs the registered generator over the attributes" do
      described_class.register(:spec_test_gen) do |attrs|
        "urn:x:#{attrs['docnumber']}"
      end

      expect(described_class.generate(:spec_test_gen, { "docnumber" => "42" }))
        .to eq("urn:x:42")
    end

    it "resolves hyphenated config names to underscored registrations" do
      described_class.register(:spec_test_gen) { |_attrs| "urn:x:y" }

      expect(described_class.generate("spec-test-gen", {})).to eq("urn:x:y")
    end

    it "raises UnknownGeneratorError for an unregistered name" do
      expect { described_class.generate(:no_such_generator, {}) }
        .to raise_error described_class::UnknownGeneratorError
    end
  end
end
