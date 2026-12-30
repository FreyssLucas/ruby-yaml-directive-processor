module Test
  module Unit
    class ComparisonDirectives < Minitest::Test
      def setup
        @engine = YamlDirectiveProcessor::Engine.new
      end

      def test_eq_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Eq.new(@engine)

        # Act & Assert
        assert_equal true, directive.process([1, 1])
        assert_equal false, directive.process([1, 2])
        assert_equal true, directive.process(["abc", "abc"])
      end

      def test_eq_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Eq.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $eq directive must be an array", error.message
      end

      def test_eq_with_more_than_two_elements_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Eq.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([1, 1, 1]) }
        assert_equal "Only 2 element for $eq directive are accepted", error.message
      end

      def test_ne_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Ne.new(@engine)

        # Act & Assert
        assert_equal true, directive.process([1, 2])
        assert_equal false, directive.process([1, 1])
      end

      def test_ne_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Ne.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $ne directive must be an array", error.message
      end

      def test_ne_with_more_than_two_elements_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Ne.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([1, 2, 3]) }
        assert_equal "Only 2 element for $ne directive are accepted", error.message
      end

      def test_lt_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Lt.new(@engine)

        # Act & Assert
        assert_equal true, directive.process([1, 2])
        assert_equal false, directive.process([2, 1])
        assert_equal false, directive.process([1, 1])
      end

      def test_lt_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Lt.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $lt directive must be an array", error.message
      end

      def test_lt_with_more_than_two_elements_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Lt.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([1, 2, 3]) }
        assert_equal "Only 2 element for $lt directive are accepted", error.message
      end

      def test_le_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Le.new(@engine)

        # Act & Assert
        assert_equal true, directive.process([1, 1])
        assert_equal true, directive.process([1, 2])
        assert_equal false, directive.process([2, 1])
      end

      def test_le_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Le.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $le directive must be an array", error.message
      end

      def test_le_with_more_than_two_elements_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Le.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([1, 2, 3]) }
        assert_equal "Only 2 element for $le directive are accepted", error.message
      end

      def test_gt_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Gt.new(@engine)

        # Act & Assert
        assert_equal true, directive.process([2, 1])
        assert_equal false, directive.process([1, 1])
        assert_equal false, directive.process([1, 2])
      end

      def test_gt_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Gt.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $gt directive must be an array", error.message
      end

      def test_gt_with_more_than_two_elements_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Gt.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([1, 2, 3]) }
        assert_equal "Only 2 element for $gt directive are accepted", error.message
      end

      def test_ge_nominal
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Ge.new(@engine)

        # Act & Assert
        assert_equal true, directive.process([1, 1])
        assert_equal true, directive.process([2, 1])
        assert_equal false, directive.process([1, 2])
      end

      def test_ge_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Ge.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $ge directive must be an array", error.message
      end

      def test_ge_with_more_than_two_elements_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Ge.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([1, 2, 3]) }
        assert_equal "Only 2 element for $ge directive are accepted", error.message
      end
    end
  end
end
