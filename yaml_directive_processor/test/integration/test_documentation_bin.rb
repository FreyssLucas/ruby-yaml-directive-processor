require "open3"
require "tmpdir"

module Test
  module Integration
    class DocumentationBin < Minitest::Test
      BIN_FILEPATH = File.expand_path("../../bin/yaml_directive_documentation", __dir__)

      def directive_expressions
        ::YamlDirectiveProcessor::DirectiveHandler.new.directive_instances.map(&:expression)
      end

      def test_bin_without_argument_must_write_document_to_default_path
        # Arrange
        Dir.mktmpdir do |dir|
          # Act
          out, err, status = Open3.capture3(BIN_FILEPATH, chdir: dir)

          # Assert
          assert status.success?, err
          assert_match(/Documentation written to/, out)

          default_filepath = File.join(dir, "doc", "directives.adoc")
          assert File.exist?(default_filepath)
          assert_match(/^= YAML Directive Processor/, File.read(default_filepath))
        end
      end

      def test_bin_with_dash_must_output_document_on_stdout
        # Act
        out, err, status = Open3.capture3(BIN_FILEPATH, "-")

        # Assert
        assert status.success?, err
        assert_match(/^= YAML Directive Processor/, out)
        assert_equal directive_expressions.size, out.scan(/^== /).size

        directive_expressions.each do |expression|
          assert_includes out, "== #{expression}"
        end
      end

      def test_bin_document_examples_and_results_must_be_valid_yaml
        # Arrange
        out, err, status = Open3.capture3(BIN_FILEPATH, "-")
        assert status.success?, err

        # Act
        blocks = out.scan(/^----$\n(.*?)^----$/m).flatten

        # Assert
        assert_equal 2 * directive_expressions.size, blocks.size

        blocks.each do |block|
          assert_kind_of Hash, YAML.load(block)
        end

        blocks.each_with_index do |block, index|
          assert_includes block, directive_expressions[index / 2] if index.even?
        end
      end

      def test_bin_with_destination_must_write_document_to_file
        # Arrange
        Dir.mktmpdir do |dir|
          destination_filepath = File.join(dir, "directives.adoc")

          # Act
          out, err, status = Open3.capture3(BIN_FILEPATH, destination_filepath)

          # Assert
          assert status.success?, err
          assert_match(/Documentation written to/, out)
          assert_match(/^= YAML Directive Processor/, File.read(destination_filepath))
        end
      end

      def test_bin_with_too_many_arguments_must_fail_with_usage
        # Act
        _out, err, status = Open3.capture3(BIN_FILEPATH, "a.adoc", "b.adoc")

        # Assert
        assert_equal false, status.success?
        assert_match(/[Uu]sage/, err)
      end

      def test_bin_with_help_options_must_print_help_and_succeed
        # Act & Assert
        ["--help", "-h"].each do |option|
          out, err, status = Open3.capture3(BIN_FILEPATH, option)

          assert status.success?, err
          assert_match(/[Uu]sage/, out)
          assert_match(/destination\.adoc/, out)
          assert_match(/doc\/directives\.adoc/, out)
          assert_equal "", err
        end
      end
    end
  end
end
