module YamlDirectiveProcessor
  module Directives
    class Add < Directive
      def expression; "$add"; end

      def description; "Return the sum of all elements of the given array."; end

      def example; { "result" => { "$add" => [1, 3, 5] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array

        elements.sum
      end
    end
  end
end
