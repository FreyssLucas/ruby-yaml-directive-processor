module YamlDirectiveProcessor
  class DirectiveHandler
    def initialize(engine)
      raise "Directive handler must be attached to an engine" unless engine.is_a? YamlDirectiveProcessor::Engine
      @engine = engine
      @directive_instances = directives_classes.map { |directive_cl| directive_cl.new(@engine) }.sort_by(&:expression)
    end

    attr_reader :directive_instances, :engine

    def directives_classes
      ObjectSpace.each_object(Class).select { |subclass|
        subclass < Directive
      }
    end

    def directive?(expression); directive_instance(expression) != nil; end
    def directive_instance(expression); directive_instances.select { |inst| inst.expression == expression }.first || nil; end
  end
end
