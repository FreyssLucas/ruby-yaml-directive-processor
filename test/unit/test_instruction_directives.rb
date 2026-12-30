module Test
  module Unit
    class InstructionDirectives < Minitest::Test
      def setup
        @engine = YamlDirectiveProcessor::Engine.new
      end

      def test_assert_with_truthy_condition
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Assert.new(@engine)

        # Act & Assert
        assert_equal true, directive.process([true])
        assert_equal true, directive.process([true, "custom message"])
      end

      def test_assert_with_falsy_condition_and_no_message_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Assert.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([false]) }
        assert_equal "Assertion failed for $assert directive", error.message
      end

      def test_assert_with_falsy_condition_and_message_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Assert.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([false, "custom message"]) }
        assert_equal "Assertion failed for $assert directive: custom message", error.message
      end

      def test_assert_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Assert.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $assert directive must be an array", error.message
      end

      def test_assert_with_bad_element_count_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Assert.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([true, "message", "extra"]) }
        assert_equal "Only 1 or 2 element for $assert directive are accepted", error.message
      end

      def test_log_prints_element
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Log.new(@engine)

        # Act & Assert
        assert_output("hello\n") { directive.process("hello") }
      end

      def test_log_returns_element_unchanged
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Log.new(@engine)
        element = { "a" => 1 }
        result = nil

        # Act & Assert
        assert_output(/a/) { result = directive.process(element) }
        assert_equal element, result
      end
    end
  end
end
