module YamlDirectiveProcessor
  module Directives
    class Max < Directive
      def expression; "$max"; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array
        raise "Given element for #{expression} directive must be a non-empty array" if elements.empty?

        elements.max
      end
    end
  end
end
