module YamlDirectiveProcessor
  class Engine
    def initialize(directive_handler = nil)
      @directive_handler = directive_handler || DirectiveHandler.new(self)
      @current_yaml_filepath = nil
      @current_yaml_folder_path = nil
    end

    attr_reader :current_yaml_filepath, :current_yaml_folder_path

    def process_from_filepath(yaml_filepath)
      update_current_file_path(yaml_filepath)
      file_content = File.open(yaml_filepath)

      process(YAML.load(file_content)).to_yaml
    end

    def process(yaml_content)
      process_directives(yaml_content)
    end

    def update_current_file_path(new_file_path)
      raise "Unexisting file #{new_file_path}" if !File.exist? new_file_path
      @current_yaml_filepath = new_file_path
      @current_yaml_folder_path = Pathname.new(@current_yaml_filepath).dirname
    end

    private

    def process_directives(yaml_content)
      case yaml_content
      when Hash
        process_hash(yaml_content)
      when Array
        process_array(yaml_content)
      else
        yaml_content
      end
    end

    def process_hash(element)
      expressions = element.keys.select { |k| @directive_handler.directive? k }

      if expressions.empty?
        element.map { |k, v|
          [k, process_directives(v)]
        }.to_h
      elsif expressions.one?
        process_directive(element, expressions.first)
      else
        raise "Several directives for same hash isn't allowed"
      end
    end

    def process_array(elements)
      elements.map { |element|
        process_directives(element)
      }
    end

    def process_directive(element, expression)
      directive = @directive_handler.directive_instance(expression)

      # Process the directive (but process content first if directive is defined to be deep processed)
      content_directive = element[expression]
      content_directive = process_directives(content_directive) if directive.deep_first?

      directive.process(content_directive)
    end
  end
end
