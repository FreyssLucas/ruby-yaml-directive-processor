module YamlDirectiveProcessor
  module Directives
    class Sub < Directive
      def expression; "$sub"; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array
        raise "Only 2 element for #{expression} directive are accepted" unless elements.size == 2

        elements[0] - elements[1]
      end
    end
  end
end
