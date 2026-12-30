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

    # Document the directive purpose, payload shape and result
    def description; raise "To be inherited"; end

    # Return an example of yaml content using this directive, as a ruby data structure
    def example; raise "To be inherited"; end

    # Return the result of processing the example in a sandbox folder
    def result; YamlDirectiveProcessor.process_example(example); end
  end
end
