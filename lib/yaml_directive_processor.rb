require "yaml"
require "pathname"

require_relative "yaml_directive_processor/directive"

Dir.glob(File.join(__dir__, "yaml_directive_processor", "directives", "**", "*.rb")).sort.each { |file| require_relative(file) }

require_relative "yaml_directive_processor/directive_handler"
require_relative "yaml_directive_processor/engine"

module YamlDirectiveProcessor

  # Load a file using the Yaml directive processor engine then apply all contained directives to it
  # @param yaml_filepath : the file path of the file to load containing yaml
  def self.load(yaml_filepath)
    YamlDirectiveProcessor::Engine.new.process_from_filepath(yaml_filepath)
  end

  # Apply directives to the yaml content given in param
  # @param yaml_content : the yaml content on which we want to process directives
  def self.process(yaml_content)
    YamlDirectiveProcessor::Engine.new.process(yaml_content)
  end
end
