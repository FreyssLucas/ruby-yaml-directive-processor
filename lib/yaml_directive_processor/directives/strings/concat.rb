module YamlDirectiveProcessor
  module Directives
    class Concat < Directive
      def expression; "$concat"; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array

        elements.join
      end
    end
  end
end
