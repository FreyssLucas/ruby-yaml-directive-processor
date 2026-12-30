module Test
  module Unit
    class DirectiveDocumentation < Minitest::Test
      def setup
        @directives = YamlDirectiveProcessor::DirectiveHandler.new.directive_instances
      end

      def test_each_directive_has_a_non_empty_description
        # Act & Assert
        @directives.each do |directive|
          assert_kind_of String, directive.description
          refute_empty directive.description
        end
      end

      def test_each_directive_has_an_example_using_its_own_expression
        # Act & Assert
        @directives.each do |directive|
          example = directive.example

          assert_kind_of Hash, example
          assert_includes example.to_yaml, directive.expression
          assert_kind_of Hash, YAML.load(example.to_yaml)
        end
      end

      def test_each_directive_example_result_must_be_computable
        # Act & Assert
        @directives.each do |directive|
          assert_kind_of Hash, directive.result
        end
      end
    end
  end
end
