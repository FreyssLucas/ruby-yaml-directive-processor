module YamlDirectiveProcessor
  module Directives
    class Glob < Directive
      include FilePathHelper

      def expression; "$glob"; end

      def description; "Return the list of files matching the given pattern, relative to the current file, as paths relative to the current file."; end

      def example; { "result" => { "$glob" => "config/*.yaml" } }; end

      def process(element)
        raise "Given element for #{expression} directive must be a string" unless element.is_a? String

        Dir.glob(resolve_path(element)).map { |path|
          Pathname.new(path).relative_path_from(engine.current_yaml_folder_path).to_s
        }
      end
    end
  end
end
