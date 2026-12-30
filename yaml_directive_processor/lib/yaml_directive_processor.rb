require "yaml"
require "pathname"
require "stringio"
require "tmpdir"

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

  # Process the given example content in a sandbox folder and return the result.
  # The sandbox contains the fixture files that examples can reference:
  # file.yaml, file.txt and config/a.yaml, config/b.yaml.
  # Side effects on the standard output (e.g. $log) are suppressed.
  def self.process_example(example)
    result = nil

    Dir.mktmpdir do |dir|
      File.write(File.join(dir, "file.yaml"), "key: value\n")
      File.write(File.join(dir, "file.txt"), "some text\n")
      Dir.mkdir(File.join(dir, "config"))
      File.write(File.join(dir, "config", "a.yaml"), "a: 1\n")
      File.write(File.join(dir, "config", "b.yaml"), "b: 2\n")
      source_filepath = File.join(dir, "source.yaml")
      File.write(source_filepath, "key: value\n")

      engine = YamlDirectiveProcessor::Engine.new
      engine.update_current_file_path(source_filepath)

      original_stdout = $stdout
      begin
        $stdout = StringIO.new
        result = engine.process(example)
      ensure
        $stdout = original_stdout
      end
    end

    result
  end
end
