module YamlDirectiveProcessor
  module Directives
    class Ge < Directive
      def expression; "$ge"; end

      def description; "Return true when the first element is greater than or equal to the second one. Only 2 elements are accepted."; end

      def example; { "result" => { "$ge" => [1, 1] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array
        raise "Only 2 element for #{expression} directive are accepted" unless elements.size == 2

        elements[0] >= elements[1]
      end
    end
  end
end
