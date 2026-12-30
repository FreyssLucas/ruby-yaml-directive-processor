module Test
  module Unit
    class DirectiveHandler < Minitest::Test
      def test_directive_handler_has_instances_registered
        # Arrange
        handler = YamlDirectiveProcessor::DirectiveHandler.new

        # Act
        instances = handler.directive_instances

        # Assert
        assert_equal 14, instances.length
        instances.map { |instance|
          assert instance.class.ancestors.map(&:name).include? "YamlDirectiveProcessor::Directive"
        }
      end

      def test_directive_handler_has_instance_accessors
        # Arrange
        handler = YamlDirectiveProcessor::DirectiveHandler.new

        # Act
        instance = handler.directive_instance("$add")

        # Assert
        assert_equal instance.expression, "$add"
      end
    end
  end
end
