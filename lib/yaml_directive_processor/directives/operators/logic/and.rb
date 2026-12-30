module YamlDirectiveProcessor
  module Directives
    class And < Directive
      def expression; "$and"; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array

        elements.all?
      end
    end
  end
end
