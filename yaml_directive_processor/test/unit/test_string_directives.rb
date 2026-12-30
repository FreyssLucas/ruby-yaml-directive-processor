module Test
  module Unit
    class StringDirectives < Minitest::Test
      def setup
        @engine = YamlDirectiveProcessor::Engine.new
      end

      def test_concat_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Concat.new(@engine)

        # Act & Assert
        assert_equal "hello world", directive.process(["hello", " ", "world"])
        assert_equal "", directive.process([])
      end

      def test_concat_with_numbers
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Concat.new(@engine)

        # Act & Assert
        assert_equal "n=3", directive.process(["n=", 3])
      end

      def test_concat_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Concat.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $concat directive must be an array", error.message
      end

      def test_format_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Format.new(@engine)

        # Act & Assert
        assert_equal "test-3", directive.process(["%s-%d", "test", 3])
        assert_equal "003.14", directive.process(["%06.2f", 3.14159])
      end

      def test_format_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Format.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $format directive must be an array", error.message
      end

      def test_format_with_empty_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Format.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([]) }
        assert_equal "Given element for $format directive must contain at least a format string", error.message
      end

      def test_format_with_first_element_not_a_string_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Format.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([123, "test"]) }
        assert_equal "First element for $format directive must be a string", error.message
      end

      def test_replace_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Replace.new(@engine)

        # Act & Assert
        assert_equal "hello yaml", directive.process(["hello world", "world", "yaml"])
        assert_equal "bbb", directive.process(["aaa", "a", "b"])
      end

      def test_replace_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Replace.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $replace directive must be an array", error.message
      end

      def test_replace_with_not_three_elements_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Replace.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process(["hello", "world"]) }
        assert_equal "Only 3 element for $replace directive are accepted", error.message
      end

      def test_replace_with_non_string_elements_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Replace.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process(["hello", 1, "yaml"]) }
        assert_equal "Given elements for $replace directive must be strings", error.message
      end
    end
  end
end
