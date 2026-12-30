module YamlDirectiveProcessor
  module Directives
    class Read < Directive
      include FilePathHelper

      def expression; "$read"; end

      def description; "Return the raw content of the file at the given path, relative to the current file."; end

      def example; { "result" => { "$read" => "file.txt" } }; end

      def process(element)
        raise "Given element for #{expression} directive must be a string" unless element.is_a? String

        File.read(resolve_path(element))
      end
    end
  end
end
