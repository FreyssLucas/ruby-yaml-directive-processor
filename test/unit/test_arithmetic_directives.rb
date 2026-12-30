module Test
  module Unit
    class ArithmeticDirectives < Minitest::Test
      def setup
        @engine = YamlDirectiveProcessor::Engine.new
      end

      def test_div_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Div.new(@engine)

        # Act & Assert
        assert_equal 2, directive.process([6, 3])
        assert_equal 3, directive.process([7, 2])
        assert_equal 3.5, directive.process([7.0, 2])
      end

      def test_div_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Div.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $div directive must be an array", error.message
      end

      def test_div_with_more_than_two_elements_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Div.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([6, 3, 1]) }
        assert_equal "Only 2 element for $div directive are accepted", error.message
      end

      def test_div_by_zero_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Div.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([6, 0]) }
        assert_equal "Cannot divide by zero with $div directive", error.message
      end

      def test_mod_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Mod.new(@engine)

        # Act & Assert
        assert_equal 1, directive.process([7, 3])
        assert_equal 0, directive.process([6, 3])
      end

      def test_mod_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Mod.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $mod directive must be an array", error.message
      end

      def test_mod_with_more_than_two_elements_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Mod.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([7, 3, 1]) }
        assert_equal "Only 2 element for $mod directive are accepted", error.message
      end

      def test_mod_by_zero_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Mod.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([7, 0]) }
        assert_equal "Cannot perform modulo by zero with $mod directive", error.message
      end

      def test_min_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Min.new(@engine)

        # Act & Assert
        assert_equal 3, directive.process([5, 3, 8])
        assert_equal(-5, directive.process([-1, -5, 0]))
      end

      def test_min_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Min.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $min directive must be an array", error.message
      end

      def test_min_with_empty_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Min.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([]) }
        assert_equal "Given element for $min directive must be a non-empty array", error.message
      end

      def test_max_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Max.new(@engine)

        # Act & Assert
        assert_equal 8, directive.process([5, 3, 8])
        assert_equal 0, directive.process([-1, -5, 0])
      end

      def test_max_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Max.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $max directive must be an array", error.message
      end

      def test_max_with_empty_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Max.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([]) }
        assert_equal "Given element for $max directive must be a non-empty array", error.message
      end
    end
  end
end
