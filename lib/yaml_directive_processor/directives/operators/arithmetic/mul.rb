module YamlDirectiveProcessor
  module Directives
    class Mul < Directive
      def expression; "$mul"; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array

        elements.inject(:*)
      end
    end
  end
end
