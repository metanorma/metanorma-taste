Encoding.default_external = Encoding::UTF_8
Encoding.default_internal = Encoding::UTF_8

source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}" }

gemspec

# The mxg stack: the metanorma gems this branch works with are carried as
# one PR per repository, cross-linked — the set is listed in
# metanorma/mxg (MXG-STACK.md). Nothing is released for it.
gem "metanorma", github: "metanorma/metanorma", branch: "feat/mxg-stack"
gem "metanorma-iso", github: "metanorma/metanorma-iso",
    branch: "feat/mxg-stack"
gem "metanorma-iho", github: "metanorma/metanorma-iho",
    branch: "feat/mxg-stack"
gem "metanorma-oiml", github: "metanorma/metanorma-oiml",
    branch: "feat/mxg-stack"

gem "kaleidl", "~> 0.1"
# Font lookup must use the fontisan mapping-snapshot fix (fontist/fontist#649);
# older fontisan releases abort taste compiles on CI. fontist 3.0.59 is the
# first release whose scan-row reader matches fontisan's accessor API.
gem "fontisan", ">= 0.4.62"
gem "fontist", ">= 3.0.59"

group :development do
  gem "canon", "~> 0.3"
  gem "debug"
  gem "metanorma-cli", github: "metanorma/metanorma-cli",
                       branch: "feat/mxg-stack"
  gem "metanorma-ribose", github: "metanorma/metanorma-ribose", branch: "main"
  gem "mnconvert"
  gem "pry"
  gem "rake", "~> 13.0"
  gem "rspec", "~> 3.0"
  gem "rspec-command", "~> 1.0"
  gem "rubocop", "~> 1"
  gem "rubocop-performance"
  gem "rubocop-rake"
  gem "rubocop-rspec"
  gem "sassc-embedded", "~> 1"
  gem "simplecov", "~> 0.15"
end

begin
  eval_gemfile("Gemfile.devel")
rescue StandardError
  nil
end

gem "relaton-iev", "2.0.2"
gem "suma", github: "metanorma/suma", branch: "main"
gem "metanorma-plugin-lutaml", github: "metanorma/metanorma-plugin-lutaml", branch: "main"

gem "metanorma-bipm", github: "metanorma/metanorma-bipm",
    branch: "feat/mxg-stack"
gem "metanorma-iec", github: "metanorma/metanorma-iec",
    branch: "feat/mxg-stack"
gem "metanorma-ietf", github: "metanorma/metanorma-ietf",
    branch: "feat/mxg-stack"
gem "metanorma-itu", github: "metanorma/metanorma-itu",
    branch: "feat/mxg-stack"
gem "metanorma-jis", github: "metanorma/metanorma-jis",
    branch: "feat/mxg-stack"
gem "metanorma-ogc", github: "metanorma/metanorma-ogc",
    branch: "feat/mxg-stack"
