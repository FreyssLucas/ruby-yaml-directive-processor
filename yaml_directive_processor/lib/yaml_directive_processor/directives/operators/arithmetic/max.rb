module YamlDirectiveProcessor
  module Directives
    class Max < Directive
      def expression; "$max"; end

      def description; "Return the largest element of the given non-empty array."; end

      def example; { "result" => { "$max" => [5, 3, 8] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array
        raise "Given element for #{expression} directive must be a non-empty array" if elements.empty?

        elements.max
      end
    end
  end
end
