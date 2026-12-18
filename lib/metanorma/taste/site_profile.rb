# frozen_string_literal: true

require "lutaml/model"

module Metanorma
  module Taste
    # The data-only site/theme profile a taste publishes at
    # data/<taste>/site.yaml. Every nested record is a typed lutaml-model
    # class so the site serializers read named fields, never a free-form
    # hash.
    #
    # The profile carries brand, palette, typography, labels, route
    # defaults, metadata/social defaults, search, theme, accessibility and
    # profile references only. Navigation, routes and the page graph are
    # derived from the document model; the profile never declares
    # navigation or document-order lists and never carries code.
    class SiteProfile < Lutaml::Model::Serializable
      class Logo < Lutaml::Model::Serializable
        attribute :file, :string
        attribute :alt, :string
      end

      class Brand < Lutaml::Model::Serializable
        attribute :name, :string
        attribute :publisher, :string
        attribute :url, :string
        attribute :home_label, :string
        attribute :logo, Logo
      end

      class Palette < Lutaml::Model::Serializable
        attribute :primary, :string
        attribute :accent, :string
        attribute :accent_deep, :string
        attribute :primary_light, :string
        attribute :accent_light, :string
        attribute :warm, :string
        attribute :warm_light, :string
        attribute :gradient, :string
      end

      class Typography < Lutaml::Model::Serializable
        attribute :font_body, :string
        attribute :font_sans, :string
        attribute :font_mono, :string
        attribute :font_url, :string
      end

      class Labels < Lutaml::Model::Serializable
        attribute :home, :string
        attribute :documents, :string
        attribute :all_documents, :string
        attribute :contents, :string
        attribute :on_this_page, :string
        attribute :previous, :string
        attribute :next, :string
        attribute :search, :string
        attribute :no_results, :string
        attribute :skip_to_content, :string
        attribute :not_found, :string
      end

      class RouteDefaults < Lutaml::Model::Serializable
        attribute :start_route, :string
        attribute :index_file, :string
        attribute :html_extension, :string
        attribute :trailing_slash, :boolean
      end

      class Social < Lutaml::Model::Serializable
        attribute :image, :string
        attribute :image_alt, :string
        attribute :open_graph_type, :string
        attribute :twitter_card, :string
      end

      class Metadata < Lutaml::Model::Serializable
        attribute :site_name, :string
        attribute :locale, :string
        attribute :publisher, :string
        attribute :keywords, :string, collection: true
        attribute :color_scheme, :string
        attribute :social, Social
      end

      class Search < Lutaml::Model::Serializable
        attribute :enabled, :boolean
        attribute :placeholder, :string
        attribute :shortcut, :string
        attribute :minimum_query_length, :integer
        attribute :no_results, :string
      end

      class ThemeSettings < Lutaml::Model::Serializable
        attribute :name, :string
        attribute :profile, :string
        attribute :stylesheet, :string
        attribute :stylesheet_source, :string
        attribute :default_mode, :string
        attribute :modes, :string, collection: true
      end

      class Accessibility < Lutaml::Model::Serializable
        attribute :standard, :string
        attribute :skip_link, :boolean
        attribute :landmarks, :boolean
        attribute :focus_visible, :boolean
        attribute :reduced_motion, :boolean
        attribute :minimum_contrast_ratio, :float
      end

      class ProfileRefs < Lutaml::Model::Serializable
        attribute :config, :string
        attribute :theme, :string
        attribute :labels, :string
        attribute :label_style, :string
        attribute :pdf_stylesheet, :string
        attribute :relaton_render, :string
        attribute :stylesheet, :string
        attribute :stylesheet_source, :string
        attribute :copyright, :string
      end

      class PageProfiles < Lutaml::Model::Serializable
        attribute :document, :string
        attribute :home, :string
      end

      class ComponentProfiles < Lutaml::Model::Serializable
        attribute :cover, :string
        attribute :intro, :string
        attribute :header, :string
        attribute :footer, :string
      end

      attribute :schema_version, :integer
      attribute :id, :string
      attribute :outputs, :string, collection: true
      attribute :title, :string
      attribute :tagline, :string
      attribute :description, :string
      attribute :language, :string
      attribute :direction, :string
      attribute :brand, Brand
      attribute :palette, Palette
      attribute :typography, Typography
      attribute :labels, Labels
      attribute :route_defaults, RouteDefaults
      attribute :metadata, Metadata
      attribute :search, Search
      attribute :theme, ThemeSettings
      attribute :accessibility, Accessibility
      attribute :profiles, ProfileRefs
      attribute :page_profiles, PageProfiles
      attribute :component_profiles, ComponentProfiles

      # The directory the profile file was read from. Relative references
      # resolve against it. Not serialized: it records where the file
      # lives, not what the file says.
      attr_accessor :source_dir

      def self.from_file(path)
        profile = from_yaml(File.read(path, encoding: "UTF-8"))
        profile.source_dir = File.dirname(File.expand_path(path))
        profile
      end

      # Resolve a profile reference (a path written relative to the
      # profile file) to an absolute path.
      def resolve_reference(reference)
        File.expand_path(reference, source_dir)
      end
    end
  end
end
