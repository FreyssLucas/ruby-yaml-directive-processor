module YamlDirectiveProcessor
  class Engine
    def process_from_filepath(yaml_filepath)
      raise "Unexisting file #{yaml_filepath}" if !File.exist? yaml_filepath

      file_content = File.open(yaml_filepath)

      process(YAML.load(file_content))
    end

    def process(yaml_content)
      # TODO : do processing
      puts "Hello World"
      yaml_content
    end
  end
end