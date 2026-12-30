module YamlDirectiveProcessor
  module Directives
    class If < Directive
      def expression; "$if"; end

      def description; "Return the processed 'then' branch when the processed 'condition' is truthy, otherwise the processed 'else' branch when present. Only the taken branch is processed."; end

      def example; { "result" => { "$if" => { "condition" => { "$eq" => [1, 1] }, "then" => "yes", "else" => "no" } } }; end

      # Only the taken branch is processed
      def deep_first?; false; end

      def process(element)
        raise "Given element for #{expression} directive must be a hash" unless element.is_a? Hash
        raise "Given element for #{expression} directive must contain a 'condition' key" unless element.key? "condition"
        raise "Given element for #{expression} directive must contain a 'then' key" unless element.key? "then"

        if engine.process(element["condition"])
          engine.process(element["then"])
        elsif element.key? "else"
          engine.process(element["else"])
        end
      end
    end
  end
end
