module YamlDirectiveProcessor
  module Directives
    class Exists < Directive
      include FilePathHelper

      def expression; "$exists"; end

      def description; "Return true when a file exists at the given path, relative to the current file."; end

      def example; { "result" => { "$exists" => "file.yaml" } }; end

      def process(element)
        raise "Given element for #{expression} directive must be a string" unless element.is_a? String

        File.exist?(resolve_path(element))
      end
    end
  end
end
