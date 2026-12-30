module YamlDirectiveProcessor
  module Directives
    class Min < Directive
      def expression; "$min"; end

      def description; "Return the smallest element of the given non-empty array."; end

      def example; { "result" => { "$min" => [5, 3, 8] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array
        raise "Given element for #{expression} directive must be a non-empty array" if elements.empty?

        elements.min
      end
    end
  end
end
