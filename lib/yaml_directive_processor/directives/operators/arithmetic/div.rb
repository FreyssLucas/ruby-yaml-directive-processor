module YamlDirectiveProcessor
  module Directives
    class Div < Directive
      def expression; "$div"; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array
        raise "Only 2 element for #{expression} directive are accepted" unless elements.size == 2
        raise "Cannot divide by zero with #{expression} directive" if elements[1] == 0

        elements[0] / elements[1]
      end
    end
  end
end
