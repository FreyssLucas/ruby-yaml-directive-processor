module YamlDirectiveProcessor
  module Directives
    class Include < Directive
      def expression; "$include"; end

      def process(element)
        raise "Given element for #{expression} directive must be a string" unless element.is_a? String
        yaml_folder_source_path = @engine.current_yaml_folder_path
        current_yaml_filepath = @engine.current_yaml_filepath

        include_path = File.join(yaml_folder_source_path, element)
        file_content = File.open(include_path)

        yaml_content = YAML.load(file_content)

        @engine.update_current_file_path(include_path)

        processed_content = @engine.process(yaml_content)

        @engine.update_current_file_path(current_yaml_filepath)

        processed_content
      end
    end
  end
end
