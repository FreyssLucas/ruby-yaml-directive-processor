require "open3"
require "tmpdir"

module Test
  module Integration
    class Bin < Minitest::Test
      BIN_FILEPATH = File.expand_path("../../bin/yaml_directive_processor", __dir__)
      SOURCE_FILEPATH = File.expand_path("success/add/src/nominal.yaml", __dir__)
      EXPECTED_FILEPATH = File.expand_path("success/add/expected/nominal.yaml", __dir__)

      def expected_result
        YAML.load(File.read(EXPECTED_FILEPATH)).to_yaml
      end

      def test_bin_without_argument_must_fail_with_usage
        # Act
        _out, err, status = Open3.capture3(BIN_FILEPATH)

        # Assert
        assert_equal false, status.success?
        assert_match(/[Uu]sage/, err)
      end

      def test_bin_with_too_many_arguments_must_fail_with_usage
        # Act
        _out, err, status = Open3.capture3(BIN_FILEPATH, "a.yaml", "b.yaml", "c.yaml")

        # Assert
        assert_equal false, status.success?
        assert_match(/[Uu]sage/, err)
      end

      def test_bin_with_missing_source_file_must_fail
        # Act
        _out, err, status = Open3.capture3(BIN_FILEPATH, "not_a_file.yaml")

        # Assert
        assert_equal false, status.success?
        assert_match(/not_a_file\.yaml/, err)
      end

      def test_bin_without_destination_must_output_result_on_stdout
        # Act
        out, err, status = Open3.capture3(BIN_FILEPATH, SOURCE_FILEPATH)

        # Assert
        assert status.success?, err
        assert_equal expected_result, out
      end

      def test_bin_with_destination_must_write_result_to_file
        # Arrange
        Dir.mktmpdir do |dir|
          destination_filepath = File.join(dir, "result.yaml")

          # Act
          out, err, status = Open3.capture3(BIN_FILEPATH, SOURCE_FILEPATH, destination_filepath)

          # Assert
          assert status.success?, err
          assert_equal "", out
          assert_equal expected_result, File.read(destination_filepath)
        end
      end

      def test_bin_with_help_options_must_print_help_and_succeed
        # Act & Assert
        ["--help", "-h"].each do |option|
          out, err, status = Open3.capture3(BIN_FILEPATH, option)

          assert status.success?, err
          assert_match(/[Uu]sage/, out)
          assert_match(/source\.yaml/, out)
          assert_equal "", err
        end
      end
    end
  end
end
