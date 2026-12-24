# frozen_string_literal: true

# kettle-jem:freeze
# To retain chunks of comments & code during shiftable templating:
# Wrap custom sections with freeze markers (e.g., as above and below this comment chunk).
# shiftable will then preserve content between those markers across template runs.
# kettle-jem:unfreeze

ruby_version = Gem::Version.new(RUBY_VERSION)
actual_version = lambda do |major, minor|
  actual = Gem::Version.new(ruby_version)
  major == actual.segments[0] && minor == actual.segments[1] && RUBY_ENGINE == "ruby"
end
coverage = actual_version.call(2, 6)

if coverage
  require "simplecov-cobertura"
  require "simplecov_json_formatter"
  require "codecov"

  SimpleCov.configure do
    add_filter "/spec/"
    add_filter "/lib/shiftable/version.rb"

    if ENV["CI"]
      # Disambiguate individual test runs
      command_name "#{ENV["GITHUB_WORKFLOW"]} Job #{ENV["GITHUB_RUN_ID"]}:#{ENV["GITHUB_RUN_NUMBER"]}"
      formatters = []
      formatters << SimpleCov::Formatter::HTMLFormatter
      formatters << SimpleCov::Formatter::CoberturaFormatter
      formatters << SimpleCov::Formatter::JSONFormatter # For CodeClimate
      formatters << SimpleCov::Formatter::Codecov # For CodeCov
      formatter SimpleCov::Formatter::MultiFormatter.new(formatters)
    else
      # Use default
      formatter SimpleCov::Formatter::HTMLFormatter
    end

    track_files "**/*.rb"
  end
else
  puts "Not running coverage on #{RUBY_ENGINE} #{RUBY_VERSION}"
end
