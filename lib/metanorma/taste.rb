# frozen_string_literal: true

require_relative "taste/base"
require_relative "taste/oiml_cs"
require_relative "taste_register"
require_relative "taste/flavor_registration"

module Metanorma
  module Taste
    # Taste-contributed output engines (see Taste::DocEngine).
    autoload :DocEngine, "metanorma/taste/doc_engine"
    autoload :UniwordDocRender, "metanorma/taste/uniword_doc_render"

    # Taste-contributed bibdata URN generators (see Taste::UrnGenerator).
    autoload :UrnGenerator, "metanorma/taste/urn_generator"

    # Data-only site/theme profiles (see Taste::SiteProfile).
    autoload :SiteProfile, "metanorma/taste/site_profile"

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

# Registry styling: tastes whose data dir carries a COMPLETE theme home
# (theme.yaml plus the templates/ it declares) register that directory
# with the metanorma-document theme system as a single-theme home
# (metanorma-document#219: the engine goes asset-free; the taste is the
# asset home). A data dir with a theme.yaml but no templates yet is an
# in-flight home: it is skipped here so the engine-hosted theme stays
# authoritative until its files land.
begin
  require "metanorma/html"
  # The single-theme seam ships with metanorma-document >= 0.5.23;
  # bundles carrying older engines keep the taste themes inert. The
  # defined? guard also covers mid-load circularity (metanorma-core
  # pulls this gem while metanorma/html is still loading).
  if defined?(Metanorma::Html::Theme) &&
      Metanorma::Html::Theme.respond_to?(:register_theme_dir)
    Metanorma::TasteRegister.instance.available_tastes.each do |taste|
      dir = Metanorma::TasteRegister.get_config(taste)&.directory
      next unless dir
      next unless File.file?(File.join(dir, "theme.yaml")) &&
        File.directory?(File.join(dir, "templates"))

      Metanorma::Html::Theme.register_theme_dir(dir)
    end
  end
rescue LoadError
  # metanorma-document unavailable; taste themes inert
end
