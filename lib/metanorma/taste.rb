# frozen_string_literal: true

require_relative "taste/base"
require_relative "taste_register"
require_relative "taste/flavor_registration"

module Metanorma
  module Taste
    # Taste-contributed output engines (see Taste::DocEngine).
    autoload :DocEngine, "metanorma/taste/doc_engine"
    autoload :UniwordDocRender, "metanorma/taste/uniword_doc_render"

    # Taste-contributed bibdata URN generators (see Taste::UrnGenerator).
    autoload :UrnGenerator, "metanorma/taste/urn_generator"

    # Convenience method for aliases
    def self.aliases
      TasteRegister.instance.aliases
    end
  end
end

# Initialize the register on load, then register the tastes with the
# metanorma-core flavor table. When metanorma-core is mid-load (it
# depends on this gem) Core::Flavors is not defined yet; register!
# early-returns and the lazy table on the core side pulls the
# registration when it is first consulted.
Metanorma::TasteRegister.instance
Metanorma::Taste::FlavorRegistration.register!
