# frozen_string_literal: true

require_relative "lib/shiftable/version"

Gem::Specification.new do |spec|
  spec.name = "shiftable"
  spec.version = Shiftable::VERSION
  spec.authors = ["Peter Boling"]
  spec.email = ["peter.boling@gmail.com"]

  spec.summary = "Easily shift record associations"
  spec.description = "Move single records (has_one) or collections (has_many) from one parent (belongs_to) to another"
  spec.homepage = "https://github.com/galtzo-floss/shiftable"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 2.5.0"

  spec.metadata["homepage_uri"] = "https://railsbling.com/tags/shiftable"
  spec.metadata["source_code_uri"] = "#{spec.homepage}/tree/v#{spec.version}"
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/v#{spec.version}/CHANGELOG.md"

  gemspec_root = __dir__
  relative_package_path = lambda do |path|
    prefix = "#{gemspec_root}/"
    (path[0, prefix.length] == prefix) ? path[prefix.length..-1] : path
  end
  enumerate_package_glob = lambda do |glob|
    files = []
    Dir.glob(glob, File::FNM_DOTMATCH).each do |path|
      next unless File.file?(path) && ![".", ".."].include?(File.basename(path))

      files << relative_package_path.call(path)
    end
    files
  end
  enumerate_package_files = lambda do |root|
    enumerate_package_glob.call(File.join(gemspec_root, root, "**", "*"))
  end
  package_metadata_files = %w[
    CHANGELOG.md
    CODE_OF_CONDUCT.md
    CONTRIBUTING.md
    LICENSE.txt
    README.md
    SECURITY.md
  ].select { |path| File.exist?(File.join(gemspec_root, path)) }

  # Specify which files are part of the released package.
  spec.files = [
    # Root package metadata
    *package_metadata_files,
    # Code / tasks / data
    *enumerate_package_files.call("lib")
  ]
  spec.bindir = "exe"
  spec.executables = []
  spec.require_paths = ["lib"]

  spec.add_dependency "activerecord", ">= 5"
  spec.add_development_dependency "activerecord-transactionable", ">= 3"
  spec.add_development_dependency "byebug", "~> 11.1"
  spec.add_development_dependency "database_cleaner-active_record", "~> 2.0"
  spec.add_development_dependency "factory_bot", "~> 6.2"
  spec.add_development_dependency "faker", "~> 2.19"
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "rspec", "~> 3.10"
  spec.add_development_dependency "rspec-benchmark", "~> 0.6"
  spec.add_development_dependency "rspec-block_is_expected", "~> 1.0"
  spec.add_development_dependency "silent_stream", "~> 1"
  spec.add_development_dependency "sqlite3", "~> 1"
  spec.add_development_dependency "yard", ">= 0.9.20"
end
