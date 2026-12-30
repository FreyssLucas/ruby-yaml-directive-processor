module YamlDirectiveProcessor
  module Directives
    class Ne < Directive
      def expression; "$ne"; end

      def description; "Return true when the two given elements are different, false otherwise. Only 2 elements are accepted."; end

      def example; { "result" => { "$ne" => [1, 2] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array
        raise "Only 2 element for #{expression} directive are accepted" unless elements.size == 2

        elements[0] != elements[1]
      end
    end
  end
end
