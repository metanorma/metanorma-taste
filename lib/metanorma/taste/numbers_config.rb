# frozen_string_literal: true

require "lutaml/model"

module Metanorma
  module Taste
    # Model for the number-authority configuration: the publishing
    # authority whose number conventions (decimal sign, grouping,
    # fraction digits) the flavor's documents typeset under, and
    # optionally one of its named formats.
    class NumbersConfig < Lutaml::Model::Serializable
      attribute :authority, :string
      attribute :format, :string

      key_value do
        map "authority", to: :authority
        map "format", to: :format
      end
    end
  end
end
