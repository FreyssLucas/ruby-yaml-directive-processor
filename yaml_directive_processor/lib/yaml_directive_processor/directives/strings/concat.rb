module YamlDirectiveProcessor
  module Directives
    class Concat < Directive
      def expression; "$concat"; end

      def description; "Return the concatenation of all elements of the given array. Non-string elements are converted to strings."; end

      def example; { "result" => { "$concat" => ["hello", " ", "world"] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array

        elements.join
      end
    end
  end
end
