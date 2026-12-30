Encoding.default_external = Encoding::UTF_8
Encoding.default_internal = Encoding::UTF_8

source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}" }

gemspec

gem "kaleidl", "~> 0.1"
# Temporary, for metanorma/metanorma#2104, which is not merged yet. This pull
# request stays unmerged until this line points at main again.
gem "metanorma", github: "metanorma/metanorma", branch: "ra/metanorma-taste-299-x2"
# Font lookup must use the fontisan mapping-snapshot fix (fontist/fontist#649);
# older fontisan releases abort taste compiles on CI. fontist 3.0.59 is the
# first release whose scan-row reader matches fontisan's accessor API.
gem "fontisan", ">= 0.4.62"
gem "fontist", ">= 3.0.59"

group :development do
  gem "canon", "~> 0.3"
  gem "debug"
  gem "metanorma-cli", github: "metanorma/metanorma-cli", branch: "main"
  gem "metanorma-ieee", github: "metanorma/metanorma-ieee", branch: "main"
  gem "metanorma-iso", github: "metanorma/metanorma-iso", branch: "main"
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

gem "metanorma-oiml", github: "metanorma/metanorma-oiml", branch: "main"
gem "relaton-iev", "2.0.2"
gem "suma", github: "metanorma/suma", branch: "main"
gem "metanorma-plugin-lutaml", github: "metanorma/metanorma-plugin-lutaml", branch: "main"
gem "metanorma-iho", github: "metanorma/metanorma-iho", branch: "main"

gem "metanorma-bipm", github: "metanorma/metanorma-bipm", branch: "main"
gem "metanorma-cc", github: "metanorma/metanorma-cc", branch: "main"
gem "metanorma-iec", github: "metanorma/metanorma-iec", branch: "main"
gem "metanorma-ietf", github: "metanorma/metanorma-ietf", branch: "main"
gem "metanorma-gb", github: "metanorma/metanorma-gb", branch: "main"
gem "metanorma-itu", github: "metanorma/metanorma-itu", branch: "main"
gem "metanorma-jis", github: "metanorma/metanorma-jis", branch: "main"
gem "metanorma-ogc", github: "metanorma/metanorma-ogc", branch: "main"
gem "metanorma-plateau", github: "metanorma/metanorma-plateau", branch: "main"
