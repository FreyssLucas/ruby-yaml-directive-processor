require "tmpdir"

module Test
  module Unit
    class YamlDirectiveProcessorModule < Minitest::Test
      def test_load_with_filepath_must_process_file_content
        # Arrange
        Dir.mktmpdir do |dir|
          filepath = File.join(dir, "source.yaml")
          File.write(filepath, "key:\n  $add:\n    - 1\n    - 2\n")

          # Act & Assert
          assert_equal({ "key" => 3 }.to_yaml, ::YamlDirectiveProcessor.load(filepath))
        end
      end

      def test_load_with_missing_file_must_raise
        # Act & Assert
        error = assert_raises(StandardError) { ::YamlDirectiveProcessor.load("not_a_file.yaml") }
        assert_equal "Unexisting file not_a_file.yaml", error.message
      end

      def test_process_with_content_must_apply_directives
        # Act & Assert
        assert_equal({ "key" => 3 }, ::YamlDirectiveProcessor.process({ "key" => { "$add" => [1, 2] } }))
      end

      def test_process_with_content_without_directive_must_return_content_unchanged
        # Arrange
        content = { "key" => "value", "list" => [1, 2] }

        # Act & Assert
        assert_equal content, ::YamlDirectiveProcessor.process(content)
      end
    end
  end
end
