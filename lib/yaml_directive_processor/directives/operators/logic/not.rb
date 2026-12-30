module YamlDirectiveProcessor
  module Directives
    class Not < Directive
      def expression; "$not"; end

      def process(element)
        raise "Given element for #{expression} directive must be a boolean" unless [true, false].include? element

        !element
      end
    end
  end
end
