# frozen_string_literal: true

require "open3"

RSpec.describe "Repository hygiene" do
  let(:root) { File.expand_path("..", __dir__) }
  let(:tracked_files) do
    # Allow removals awaiting staging in a developer's working tree.
    tracked, status = Open3.capture2("git", "ls-files", "-z", chdir: root)
    expect(status).to be_success
    deleted, status = Open3.capture2("git", "ls-files", "--deleted", "-z",
                                  chdir: root)
    expect(status).to be_success
    tracked.split("\0") - deleted.split("\0")
  end

  {
    "the local dependency lock" => ["Gemfile.lock"],
    "compilation output" => %w[
      spec/assets/test.asciidoc.log.txt spec/assets/test.doc
      spec/assets/test.err.html spec/assets/test.html spec/assets/test.pdf
      spec/assets/test.pdf.err spec/assets/test.pdf.fo.xml
      spec/assets/test.presentation.xml spec/assets/test.xml
    ],
    "RSpec example status" => ["spec/examples.txt"],
  }.each do |description, paths|
    it "excludes #{description} from version control" do
      expect(tracked_files & paths).to be_empty

      ignored, status = Open3.capture2(
        "git", "check-ignore", "--no-index", "--", *paths, chdir: root
      )
      expect(status).to be_success
      expect(ignored.lines.map(&:chomp)).to match_array(paths)
    end
  end

  it "keeps the compilation source fixture in version control" do
    path = "spec/assets/test.adoc"
    expect(tracked_files).to include(path)
    _, status = Open3.capture2("git", "check-ignore", "--no-index", "--",
                              path, chdir: root)
    expect(status.exitstatus).to eq(1)
  end
end
