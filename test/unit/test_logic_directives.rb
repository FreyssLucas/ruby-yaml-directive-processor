module Test
  module Unit
    class LogicDirectives < Minitest::Test
      def setup
        @engine = YamlDirectiveProcessor::Engine.new
      end

      def test_and_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::And.new(@engine)

        # Act & Assert
        assert_equal true, directive.process([true, true])
        assert_equal false, directive.process([true, false])
        assert_equal true, directive.process([])
      end

      def test_and_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::And.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $and directive must be an array", error.message
      end

      def test_or_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Or.new(@engine)

        # Act & Assert
        assert_equal true, directive.process([false, true])
        assert_equal false, directive.process([false, false])
        assert_equal false, directive.process([])
      end

      def test_or_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Or.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $or directive must be an array", error.message
      end

      def test_not_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Not.new(@engine)

        # Act & Assert
        assert_equal false, directive.process(true)
        assert_equal true, directive.process(false)
      end

      def test_not_with_not_a_boolean_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Not.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_a_boolean") }
        assert_equal "Given element for $not directive must be a boolean", error.message
      end

      def test_empty_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Empty.new(@engine)

        # Act & Assert
        assert_equal true, directive.process("")
        assert_equal false, directive.process("abc")
        assert_equal true, directive.process([])
        assert_equal false, directive.process([1])
        assert_equal true, directive.process({})
        assert_equal false, directive.process({ "a" => 1 })
        assert_equal true, directive.process(nil)
      end

      def test_empty_with_unsupported_type_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Empty.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process(1) }
        assert_equal "Given element for $empty directive must be a string, an array, a hash or nil", error.message
      end
    end
  end
end
