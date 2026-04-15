module YamlDirectiveProcessor
  class Directive
    def initialize(engine)
      raise "Directive must be attached to an engine" unless engine.is_a? YamlDirectiveProcessor::Engine
      @engine = engine
    end

    attr_reader :engine

    def expression; raise "To be inherited"; end

    def process(element)
      raise "To be inherited"
    end

    # By default, deep first for directives
    def deep_first?; true; end
  end
end
