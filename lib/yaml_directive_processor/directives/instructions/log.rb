module YamlDirectiveProcessor
  module Directives
    class Log < Directive
      def expression; "$log"; end

      def process(element)
        puts element

        element
      end
    end
  end
end
