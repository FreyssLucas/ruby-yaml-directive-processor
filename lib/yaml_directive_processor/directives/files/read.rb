module YamlDirectiveProcessor
  module Directives
    class Read < Directive
      include FilePathHelper

      def expression; "$read"; end

      def process(element)
        raise "Given element for #{expression} directive must be a string" unless element.is_a? String

        File.read(resolve_path(element))
      end
    end
  end
end
