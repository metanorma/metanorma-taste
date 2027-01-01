# frozen_string_literal: true

module Metanorma
  module Taste
    # OIML-CS uses the ISO document model for validation and presentation.
    class OimlCs < Base
      def process_input_adoc_overrides(...)
        # Both XML plans traverse MathML children even without formulas.
        # Resolve their mappings before validation builds the first plan.
        Mml::LazyElements.preload!(Mml::V3) if defined?(Mml::LazyElements)
        super
      end
    end
  end
end
