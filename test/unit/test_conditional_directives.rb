module Test
  module Unit
    class ConditionalDirectives < Minitest::Test
      def setup
        @engine = YamlDirectiveProcessor::Engine.new
      end

      def test_if_with_true_condition
        # Arrange
        directive = YamlDirectiveProcessor::Directives::If.new(@engine)

        # Act & Assert
        assert_equal "then", directive.process({ "condition" => true, "then" => "then", "else" => "else" })
      end

      def test_if_with_false_condition
        # Arrange
        directive = YamlDirectiveProcessor::Directives::If.new(@engine)

        # Act & Assert
        assert_equal "else", directive.process({ "condition" => false, "then" => "then", "else" => "else" })
      end

      def test_if_with_false_condition_and_no_else
        # Arrange
        directive = YamlDirectiveProcessor::Directives::If.new(@engine)

        # Act & Assert
        assert_nil directive.process({ "condition" => false, "then" => "then" })
      end

      def test_if_with_condition_as_directive
        # Arrange
        directive = YamlDirectiveProcessor::Directives::If.new(@engine)

        # Act & Assert
        assert_equal "then", directive.process({ "condition" => { "$eq" => [1, 1] }, "then" => "then", "else" => "else" })
      end

      def test_if_does_not_process_else_branch_when_condition_is_true
        # Arrange
        directive = YamlDirectiveProcessor::Directives::If.new(@engine)

        # Act & Assert
        assert_equal "then", directive.process({ "condition" => true, "then" => "then", "else" => { "$div" => [1, 0] } })
      end

      def test_if_does_not_process_then_branch_when_condition_is_false
        # Arrange
        directive = YamlDirectiveProcessor::Directives::If.new(@engine)

        # Act & Assert
        assert_equal "else", directive.process({ "condition" => false, "then" => { "$div" => [1, 0] }, "else" => "else" })
      end

      def test_if_with_not_a_hash_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::If.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_a_hash") }
        assert_equal "Given element for $if directive must be a hash", error.message
      end

      def test_if_without_condition_key_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::If.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process({ "then" => "then" }) }
        assert_equal "Given element for $if directive must contain a 'condition' key", error.message
      end

      def test_if_without_then_key_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::If.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process({ "condition" => true }) }
        assert_equal "Given element for $if directive must contain a 'then' key", error.message
      end

      def test_default_with_present_value
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Default.new(@engine)

        # Act & Assert
        assert_equal "kept", directive.process(["kept", "fallback"])
      end

      def test_default_with_nil_value
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Default.new(@engine)

        # Act & Assert
        assert_equal "fallback", directive.process([nil, "fallback"])
      end

      def test_default_with_false_value
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Default.new(@engine)

        # Act & Assert
        assert_equal "fallback", directive.process([false, "fallback"])
      end

      def test_default_processes_value
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Default.new(@engine)

        # Act & Assert
        assert_equal 3, directive.process([{ "$add" => [1, 2] }, "fallback"])
      end

      def test_default_does_not_process_fallback_when_value_is_present
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Default.new(@engine)

        # Act & Assert
        assert_equal "kept", directive.process(["kept", { "$div" => [1, 0] }])
      end

      def test_default_processes_fallback_when_value_is_nil
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Default.new(@engine)

        # Act & Assert
        assert_equal 3, directive.process([nil, { "$add" => [1, 2] }])
      end

      def test_default_with_not_an_array_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Default.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_an_array") }
        assert_equal "Given element for $default directive must be an array", error.message
      end

      def test_default_with_more_than_two_elements_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Default.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process([1, 2, 3]) }
        assert_equal "Only 2 element for $default directive are accepted", error.message
      end

      def test_switch_with_matching_case
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Switch.new(@engine)

        # Act & Assert
        assert_equal "three", directive.process({ "value" => 3, "cases" => { 3 => "three", 4 => "four" }, "default" => "other" })
      end

      def test_switch_with_default_when_no_case_matches
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Switch.new(@engine)

        # Act & Assert
        assert_equal "other", directive.process({ "value" => 5, "cases" => { 3 => "three" }, "default" => "other" })
      end

      def test_switch_without_match_and_without_default
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Switch.new(@engine)

        # Act & Assert
        assert_nil directive.process({ "value" => 5, "cases" => { 3 => "three" } })
      end

      def test_switch_processes_value
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Switch.new(@engine)

        # Act & Assert
        assert_equal "three", directive.process({ "value" => { "$add" => [1, 2] }, "cases" => { 3 => "three" } })
      end

      def test_switch_processes_matching_case_only
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Switch.new(@engine)

        # Act & Assert
        assert_equal "three", directive.process({ "value" => 3, "cases" => { 3 => { "$concat" => ["th", "ree"] }, 4 => { "$div" => [1, 0] } } })
      end

      def test_switch_with_not_a_hash_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Switch.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process("not_a_hash") }
        assert_equal "Given element for $switch directive must be a hash", error.message
      end

      def test_switch_without_value_key_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Switch.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process({ "cases" => {} }) }
        assert_equal "Given element for $switch directive must contain a 'value' key", error.message
      end

      def test_switch_without_cases_key_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Switch.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process({ "value" => 1 }) }
        assert_equal "Given element for $switch directive must contain a 'cases' key", error.message
      end

      def test_switch_with_cases_not_a_hash_must_raise
        # Arrange
        directive = YamlDirectiveProcessor::Directives::Switch.new(@engine)

        # Act & Assert
        error = assert_raises(StandardError) { directive.process({ "value" => 1, "cases" => "not_a_hash" }) }
        assert_equal "The 'cases' key for $switch directive must be a hash", error.message
      end
    end
  end
end
