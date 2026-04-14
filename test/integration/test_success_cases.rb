module Test
  module Integration
    class SuccessCases < Minitest::Test
      def test_process_from_success_folder_must_be_ok
        # Arrange
        engine = ::YamlDirectiveProcessor::Engine.new()
        Dir.glob(File.join(__dir__, "success", "*", "src", "*.yaml")).sort.each { |complete_file_path|
          directive_name = complete_file_path.split("/")[-3]
          case_name = complete_file_path.split("/")[-1].delete_suffix(".yaml")
          puts "Start integration-success test case '#{case_name}' for '#{directive_name}' directive"

          # Act
          result = engine.process_from_filepath(complete_file_path)

          # Assert
          assert_equal expected_result_content(directive_name, case_name), result
          puts "End integration-success test case '#{case_name}' for '#{directive_name}' directive"
        }
      end

      private

      def expected_result_path(directive_name, case_name)
        File.join(__dir__, "success", directive_name, "expected", "#{case_name}.yaml")
      end

      def expected_result_content(directive_name, case_name)
        file_content = File.open(expected_result_path(directive_name, case_name))
        YAML.load(file_content).to_yaml
      end
    end
  end
end
