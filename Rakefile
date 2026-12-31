require "bundler/gem_tasks"
require "rspec/core/rake_task"
require "metanorma/gem_tasks"

Metanorma::GemTasks.install

# The gem ships precompiled CSS: released metanorma gems never compile
# SCSS at runtime (the released metanorma-iso 3.5.12-3.5.22 shipped
# SCSS-only and were yanked - metanorma/isodoc#862, #1763). Every
# data/<flavor>/*.scss must have a sibling .css, committed and fresh at
# release time (pre_build_command in release.yml), and the flavor
# configs wire the .css so consumers never require sassc-embedded. The
# compiled CSS keeps the isodoc liquid font placeholders; fonts resolve
# per document at render time through liquid, not sassc. The SCSS
# compiler leg lived in the removed IsoDoc::GemTasks; update the CSS out
# of band when a SCSS source changes.
SCSS_GLOB = "data/*/*.scss"

RSpec::Core::RakeTask.new(:spec)

desc "Fail the build when a data SCSS has no sibling precompiled CSS"
task :scss_css_guard do
  missing = Dir[SCSS_GLOB].reject do |src|
    File.exist?(src.sub(/\.scss\z/, ".css"))
  end
  unless missing.empty?
    raise "SCSS without precompiled sibling CSS - commit the CSS files: #{missing.join(', ')}"
  end
end

task default: %i[spec scss_css_guard]
