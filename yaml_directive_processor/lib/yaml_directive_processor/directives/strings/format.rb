module YamlDirectiveProcessor
  module Directives
    class Format < Directive
      def expression; "$format"; end

      def description; "Return the first element used as a sprintf format string, applied to the remaining elements as arguments."; end

      def example; { "result" => { "$format" => ["%s-%d", "test", 3] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array
        raise "Given element for #{expression} directive must contain at least a format string" if elements.empty?
        raise "First element for #{expression} directive must be a string" unless elements[0].is_a? String

        elements[0] % elements[1..-1]
      end
    end
  end
end
