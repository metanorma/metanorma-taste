# frozen_string_literal: true

require "metanorma/document"
require "metanorma/html"

RSpec.describe "the WMO label profile" do
  # The wmo taste renders through the iho stack, so it must give the IHO
  # numbers: subfigures 1-1-1, 1-1-2, and A-1-1 in annexes.
  it "numbers subfigures in clauses and annexes as IHO does" do
    root = parse(<<~XML)
      <metanorma xmlns="https://www.metanorma.org/ns/standoc" type="presentation" flavor="iho">
        <sections>
          <clause id="c1">
            <figure id="f1">
              <figure id="s1"/>
              <figure id="s2"/>
            </figure>
          </clause>
        </sections>
        <annex id="a1">
          <figure id="f2">
            <figure id="s3"/>
            <figure id="s4"/>
          </figure>
        </annex>
      </metanorma>
    XML

    expect(subfigure_numbers(root))
      .to eq(["Figure 1-1-1", "Figure 1-1-2", "Figure A-1-1", "Figure A-1-2"])
  end

  def parse(xml)
    step = Metanorma::Mirror::Output::Pipeline::Steps::ParseXml.new
    step.flavor_class("iho").from_xml(xml)
  end

  def subfigure_numbers(root)
    profile = File.expand_path("../../../data/wmo/wmo_label_style.lml", __dir__)
    labeller = Metanorma::Html::Labeller.new(profile, root: root)
    elements = models(root).to_h { |model| [model_id(model), model] }
    %w[s1 s2 s3 s4].map { |id| labeller.label_for(elements.fetch(id)).value }
  end

  def models(node)
    return [] unless node.is_a?(Lutaml::Model::Serializable)

    children = node.class.attributes.keys
      .flat_map { |name| Array(node.public_send(name)) }
    [node] + children.flat_map { |child| models(child) }
  end

  def model_id(model)
    model.id if model.class.attributes.key?(:id)
  end
end
