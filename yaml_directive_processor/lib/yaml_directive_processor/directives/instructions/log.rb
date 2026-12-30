module YamlDirectiveProcessor
  module Directives
    class Log < Directive
      def expression; "$log"; end

      def description; "Print the given element on the standard output and return it unchanged."; end

      def example; { "result" => { "$log" => "hello" } }; end

      def process(element)
        puts element

        element
      end
    end
  end
end
