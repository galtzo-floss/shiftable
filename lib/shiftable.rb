# frozen_string_literal: true

require_relative "shiftable/shifting"
require_relative "shiftable/shifting_record"
require_relative "shiftable/shifting_polymorphic_relation"
require_relative "shiftable/shifting_relation"
require_relative "shiftable/mod_signature"
require_relative "shiftable/collection"
require_relative "shiftable/single"
require "version_gem"
require_relative "shiftable/version"

module Shiftable
  class Error < StandardError; end
end

Shiftable::Version.class_eval do
  extend VersionGem::Basic
end
