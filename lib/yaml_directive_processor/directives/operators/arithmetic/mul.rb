module YamlDirectiveProcessor
  module Directives
    class Mul < Directive
      def expression; "$mul"; end

      def description; "Return the product of all elements of the given array."; end

      def example; { "result" => { "$mul" => [2, 3, 4] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array

        elements.inject(:*)
      end
    end
  end
end
