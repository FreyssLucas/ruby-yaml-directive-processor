module YamlDirectiveProcessor
  module Directives
    class Or < Directive
      def expression; "$or"; end

      def description; "Return true when at least one element of the given array is truthy, false otherwise."; end

      def example; { "result" => { "$or" => [false, true] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array

        elements.any?
      end
    end
  end
end
