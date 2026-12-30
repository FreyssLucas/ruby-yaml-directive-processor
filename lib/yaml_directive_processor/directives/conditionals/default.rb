module YamlDirectiveProcessor
  module Directives
    class Default < Directive
      def expression; "$default"; end

      # The fallback is processed only when the value is nil or false
      def deep_first?; false; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array
        raise "Only 2 element for #{expression} directive are accepted" unless elements.size == 2

        value = engine.process(elements[0])

        value ? value : engine.process(elements[1])
      end
    end
  end
end
