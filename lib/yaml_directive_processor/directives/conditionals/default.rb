module YamlDirectiveProcessor
  module Directives
    class Default < Directive
      def expression; "$default"; end

      def description; "Return the processed first element when it is truthy, otherwise the processed second element. The second element is processed only when the first one is nil or false."; end

      def example; { "result" => { "$default" => [nil, "fallback"] } }; end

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
