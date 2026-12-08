Encoding.default_external = Encoding::UTF_8
Encoding.default_internal = Encoding::UTF_8

source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}" }

gemspec

gem "metanorma-core", "~> 0.2.7"
gem "metanorma-standoc", "~> 3.5.42"
gem "kaleidl", "~> 0.1"
gem "metanorma", github: "metanorma/metanorma", branch: "main"

group :development do
  gem "canon", "~> 0.3"
  gem "debug"
  gem "metanorma-cli", github: "metanorma/metanorma-cli", branch: "main"
  gem "metanorma-generic", github: "metanorma/metanorma-generic", branch: "main"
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
gem "metanorma-document", github: "metanorma/metanorma-document", branch: "main"
gem "isodoc", github: "metanorma/isodoc", branch: "main"
gem "isodoc-i18n", github: "metanorma/isodoc-i18n", branch: "main"
gem "metanorma-utils", github: "metanorma/metanorma-utils", branch: "main"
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
