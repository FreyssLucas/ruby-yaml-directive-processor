module YamlDirectiveProcessor
  module Directives
    class Not < Directive
      def expression; "$not"; end

      def description; "Return the negation of the given boolean."; end

      def example; { "result" => { "$not" => true } }; end

      def process(element)
        raise "Given element for #{expression} directive must be a boolean" unless [true, false].include? element

        !element
      end
    end
  end
end
