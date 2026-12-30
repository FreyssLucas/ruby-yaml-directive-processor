module YamlDirectiveProcessor
  module Directives
    class Replace < Directive
      def expression; "$replace"; end

      def description; "Return the first element with all occurrences of the second element replaced by the third one. Only 3 string elements are accepted."; end

      def example; { "result" => { "$replace" => ["hello world", "world", "yaml"] } }; end

      def process(elements)
        raise "Given element for #{expression} directive must be an array" unless elements.is_a? Array
        raise "Only 3 element for #{expression} directive are accepted" unless elements.size == 3
        raise "Given elements for #{expression} directive must be strings" unless elements.all? { |element| element.is_a? String }

        elements[0].gsub(elements[1], elements[2])
      end
    end
  end
end
