require 'minitest/autorun'
require_relative '../lib/yaml_directive_processor'

Dir.glob(File.join(__dir__, "integration", "test_*.rb")).each{|file| require_relative(file)}