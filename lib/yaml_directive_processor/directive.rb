module YamlDirectiveProcessor
  class Directive
    def initialize
    end

    def expression; raise "To be inherited"; end

    def process(element)
      raise "To be inherited"
    end

    # By default, deep first for directives
    def deep_first?; true; end
  end
end
