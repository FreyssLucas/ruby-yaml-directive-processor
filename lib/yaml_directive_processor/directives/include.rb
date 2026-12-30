module YamlDirectiveProcessor
  module Directives
    class Include < Directive
      include FilePathHelper

      def expression; "$include"; end

      def process(element)
        raise "Given element for #{expression} directive must be a string" unless element.is_a? String
        current_yaml_filepath = @engine.current_yaml_filepath

        include_path = resolve_path(element)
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
