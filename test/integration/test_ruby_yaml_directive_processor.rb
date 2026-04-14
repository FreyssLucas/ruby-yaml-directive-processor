module Test
  module Integration
    class YamlDirectiveProcessor < Minitest::Test
      def test_process_from_filepath_no_yaml_file_must_raise
        # Arrange
        engine = ::YamlDirectiveProcessor::Engine.new()

        # Act & Assert
        error = assert_raises(StandardError, "This should have raised due to bad parameter") {
          engine.process_from_filepath("not_a_file_path")
        }
        assert_equal "Unexisting file not_a_file_path", error.message
      end

      def test_process_void_content_ok
        # Arrange
        engine = ::YamlDirectiveProcessor::Engine.new()

        # Act & Assert
        assert_equal "".to_yaml, engine.process("")
      end
    end
  end
end
