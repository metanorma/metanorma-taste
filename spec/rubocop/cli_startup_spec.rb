# frozen_string_literal: true

require "json"
require "open3"
require "rbconfig"
require "rubocop"

RSpec.describe RuboCop::CLI do
  let(:result) do
    Open3.capture3(
      RbConfig.ruby, Gem.bin_path("rubocop", "rubocop"),
      "--cache", "false", "--format", "json", "Gemfile",
      chdir: File.expand_path("../..", __dir__)
    )
  end

  it "starts with the repository configuration" do
    # Existing offenses return 1; configuration and startup errors return 2.
    expect([0, 1]).to include(result.last.exitstatus), result[1]
  end

  it "inspects the requested file" do
    summary = JSON.parse(result.first).fetch("summary")
    expect(summary.fetch("inspected_file_count")).to eq(1)
  end
end
