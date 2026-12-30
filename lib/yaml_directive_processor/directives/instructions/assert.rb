module YamlDirectiveProcessor
  module Directives
    class Assert < Directive
      def expression; "$assert"; end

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
