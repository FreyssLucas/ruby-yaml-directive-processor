module Test
  module Integration
    class SuccessCases < Minitest::Test

      # Create a test function for each yaml file into success folder
      Dir.glob(File.join(__dir__, "success", "*", "src", "*.yaml")).sort.each { |complete_file_path|
        directive_name = complete_file_path.split("/")[-3]
        case_name = complete_file_path.split("/")[-1].delete_suffix(".yaml")

        define_method("test_process_directive_#{directive_name}_for_#{case_name}_case_must_be_ok") do
          puts "Start integration-success test case '#{case_name}' for '#{directive_name}' directive"
          engine = ::YamlDirectiveProcessor::Engine.new()

          # Act
          result = engine.process_from_filepath(complete_file_path)

          # Assert
          assert_equal expected_result_content(directive_name, case_name), result
          puts "End integration-success test case '#{case_name}' for '#{directive_name}' directive"
        end
      }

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
