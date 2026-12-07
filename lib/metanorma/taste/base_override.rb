# frozen_string_literal: true

require "lutaml/model"
require_relative "filename_attributes"
require_relative "value_attributes"
require_relative "biblio_sort_item"
require_relative "numbers_config"

module Metanorma
  module Taste
    # Model for base-override configuration
    # Contains nested filename-attributes and value-attributes
    class BaseOverride < Lutaml::Model::Serializable
      attribute :filename_attributes, FilenameAttributes
      attribute :value_attributes, ValueAttributes
      attribute :numbers, NumbersConfig
      attribute :bibliography_sort, BiblioSortItem, collection: true
      attribute :doc_engine, :string
      attribute :urn_generator, :string
      attribute :fonts_manifest, :hash

      key_value do
        map "filename-attributes", to: :filename_attributes
        map "value-attributes", to: :value_attributes
        map "numbers", to: :numbers
        map "bibliography-sort", to: :bibliography_sort
        map "doc-engine", to: :doc_engine
        map "urn-generator", to: :urn_generator
        map "fonts-manifest", to: :fonts_manifest
      end
    end
  end
end
