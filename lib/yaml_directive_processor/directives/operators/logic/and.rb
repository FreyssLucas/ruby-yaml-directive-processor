module YamlDirectiveProcessor
  module Directives
    class And < Directive
      def expression; "$and"; end

      def description; "Return true when all elements of the given array are truthy, false otherwise."; end

      def example; { "result" => { "$and" => [true, { "$eq" => [1, 1] }] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array

        elements.all?
      end
    end
  end
end
