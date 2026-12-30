module YamlDirectiveProcessor
  module Directives
    class Mod < Directive
      def expression; "$mod"; end

      def description; "Return the modulo of the first element by the second one. Only 2 elements are accepted and the second one must not be zero."; end

      def example; { "result" => { "$mod" => [7, 3] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array
        raise "Only 2 element for #{expression} directive are accepted" unless elements.size == 2
        raise "Cannot perform modulo by zero with #{expression} directive" if elements[1] == 0

        elements[0] % elements[1]
      end
    end
  end
end
