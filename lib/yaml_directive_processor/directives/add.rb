module YamlDirectiveProcessor
  module Directives
    class Add < Directive
      def expression; "$add"; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array

        elements.sum
      end
    end
  end
end
