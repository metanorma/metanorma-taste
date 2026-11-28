# frozen_string_literal: true

require "fileutils"
require "metanorma"

RSpec.describe "WMO co-publisher conjunction" do
  # The "In conjunction with the …" cover block is an optional element:
  # it renders only when the source marks a publisher beyond the WMO
  # (:publisher_2: / :publisher_abbr_2: / :publisher_logo_2:), and the
  # partner's logo and name come from document bibdata — no partner art
  # is hard-coded in the furniture. One compile per process: the
  # compile pipeline is not re-runnable in-process, so this spec covers
  # the gate-off side (a document without a co-publisher carries no
  # conjunction block) and asserts the furniture reads bibdata
  # structurally.
  base_dir = "spec/assets"
  base_name = "test"

  before(:all) do
    Dir.glob(File.join(base_dir, "#{base_name}.*"))
      .reject { |f| f.end_with?(".adoc") }
      .each { |f| FileUtils.rm_f(f) }

    Metanorma::Compile.new.compile(
      File.join(base_dir, "#{base_name}.adoc"),
      type: "wmo", agree_to_terms: true,
    )
    @html = File.read(File.join(base_dir, "#{base_name}.html"))
  end

  after(:all) do
    Dir.glob(File.join(base_dir, "#{base_name}.*"))
      .reject { |f| f.end_with?(".adoc") }
      .each { |f| FileUtils.rm_f(f) }
  end

  subject(:html) { @html }

  it "omits the conjunction block when no co-publisher is marked" do
    expect(html).not_to include('class="wmo-conjunction-group"')
    expect(html).not_to include("In conjunction with")
  end

  it "gates the HTML conjunction on the bibdata co-publisher logos" do
    cover = File.read(File.expand_path("../../../data/wmo/htmlcoverpage.html", __dir__))
    expect(cover).to include("{% if copublisher_logos.size > 1 %}")
  end

  it "renders the PDF conjunction from bibdata, not hard-coded art" do
    xsl = File.read(File.expand_path("../../../data/wmo/wmo.xsl", __dir__))
    expect(xsl).to include("mn:contributor[mn:role/@type = 'publisher']")
    expect(xsl).not_to include("$WMO-IHO-Emblem")
  end
end
