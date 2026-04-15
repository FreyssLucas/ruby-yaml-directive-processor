module YamlDirectiveProcessor
  module Directives
    class Include < Directive
      def expression; "$include"; end

      def process(element)
        raise "Given element for #{expression} directive must be a string" unless element.is_a? String
        yaml_source_path = @engine.current_yaml_folder_path
        file_content = File.open(File.join(yaml_source_path, element))

        yaml_content = YAML.load(file_content)

        @engine.process(yaml_content)
      end
    end
  end
end
