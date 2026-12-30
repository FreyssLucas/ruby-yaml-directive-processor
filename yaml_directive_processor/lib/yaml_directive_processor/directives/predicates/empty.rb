module YamlDirectiveProcessor
  module Directives
    class Empty < Directive
      def expression; "$empty"; end

      def description; "Return true when the given string, array or hash is empty, or when the given element is nil."; end

      def example; { "result" => { "$empty" => [] } }; end

      def process(element)
        raise "Given element for #{expression} directive must be a string, an array, a hash or nil" unless element.nil? || element.is_a?(String) || element.is_a?(Array) || element.is_a?(Hash)

        element.nil? || element.empty?
      end
    end
  end
end
