module YamlDirectiveProcessor
  module Directives
    class Switch < Directive
      def expression; "$switch"; end

      def description; "Return the processed case matching the processed 'value', or the processed 'default' when no case matches. Only the matching case is processed."; end

      def example; { "result" => { "$switch" => { "value" => 3, "cases" => { 3 => "three", 4 => "four" }, "default" => "other" } } }; end

      # Only the matching case (or the default) is processed
      def deep_first?; false; end

      def process(element)
        raise "Given element for #{expression} directive must be a hash" unless element.is_a? Hash
        raise "Given element for #{expression} directive must contain a 'value' key" unless element.key? "value"
        raise "Given element for #{expression} directive must contain a 'cases' key" unless element.key? "cases"
        raise "The 'cases' key for #{expression} directive must be a hash" unless element["cases"].is_a? Hash

        value = engine.process(element["value"])
        cases = element["cases"]

        if cases.key? value
          engine.process(cases[value])
        elsif element.key? "default"
          engine.process(element["default"])
        end
      end
    end
  end
end
