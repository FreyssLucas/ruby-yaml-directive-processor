module YamlDirectiveProcessor
  module Directives
    class Assert < Directive
      def expression; "$assert"; end

      def description; "Return true when the first element is truthy, otherwise raise an error with the given message. Only 1 or 2 elements are accepted."; end

      def example; { "result" => { "$assert" => [{ "$eq" => [1, 1] }, "numbers must be equal"] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array
        raise "Only 1 or 2 element for #{expression} directive are accepted" unless [1, 2].include? elements.size

        return true if elements[0]

        message = elements.size == 2 ? ": #{elements[1]}" : ""
        raise "Assertion failed for #{expression} directive#{message}"
      end
    end
  end
end
