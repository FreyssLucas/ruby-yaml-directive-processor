require "tmpdir"

module Test
  module Unit
    class FileDirectives < Minitest::Test
      def with_engine_in_tmp_folder
        Dir.mktmpdir do |dir|
          yaml_filepath = File.join(dir, "config.yaml")
          File.write(yaml_filepath, "key: value")

          engine = YamlDirectiveProcessor::Engine.new
          engine.update_current_file_path(yaml_filepath)

          yield dir, engine
        end
      end

      def test_read_nominal
        with_engine_in_tmp_folder do |dir, engine|
          # Arrange
          File.write(File.join(dir, "data.txt"), "hello world")
          directive = YamlDirectiveProcessor::Directives::Read.new(engine)

          # Act & Assert
          assert_equal "hello world", directive.process("data.txt")
        end
      end

      def test_read_in_subfolder
        with_engine_in_tmp_folder do |dir, engine|
          # Arrange
          Dir.mkdir(File.join(dir, "sub"))
          File.write(File.join(dir, "sub", "data.txt"), "content")
          directive = YamlDirectiveProcessor::Directives::Read.new(engine)

          # Act & Assert
          assert_equal "content", directive.process("sub/data.txt")
        end
      end

      def test_read_with_not_a_string_must_raise
        with_engine_in_tmp_folder do |dir, engine|
          # Arrange
          directive = YamlDirectiveProcessor::Directives::Read.new(engine)

          # Act & Assert
          error = assert_raises(StandardError) { directive.process(123) }
          assert_equal "Given element for $read directive must be a string", error.message
        end
      end

      def test_read_with_missing_file_must_raise
        with_engine_in_tmp_folder do |dir, engine|
          # Arrange
          directive = YamlDirectiveProcessor::Directives::Read.new(engine)

          # Act & Assert
          assert_raises(Errno::ENOENT) { directive.process("missing.txt") }
        end
      end

      def test_exists_nominal
        with_engine_in_tmp_folder do |dir, engine|
          # Arrange
          File.write(File.join(dir, "data.txt"), "hello")
          directive = YamlDirectiveProcessor::Directives::Exists.new(engine)

          # Act & Assert
          assert_equal true, directive.process("data.txt")
          assert_equal false, directive.process("missing.txt")
        end
      end

      def test_exists_with_not_a_string_must_raise
        with_engine_in_tmp_folder do |dir, engine|
          # Arrange
          directive = YamlDirectiveProcessor::Directives::Exists.new(engine)

          # Act & Assert
          error = assert_raises(StandardError) { directive.process(123) }
          assert_equal "Given element for $exists directive must be a string", error.message
        end
      end

      def test_glob_nominal
        with_engine_in_tmp_folder do |dir, engine|
          # Arrange
          File.write(File.join(dir, "b.txt"), "b")
          File.write(File.join(dir, "a.txt"), "a")
          Dir.mkdir(File.join(dir, "sub"))
          File.write(File.join(dir, "sub", "c.txt"), "c")
          directive = YamlDirectiveProcessor::Directives::Glob.new(engine)

          # Act & Assert
          assert_equal ["a.txt", "b.txt"], directive.process("*.txt")
          assert_equal ["sub/c.txt"], directive.process("sub/*.txt")
          assert_equal [], directive.process("*.md")
        end
      end

      def test_glob_with_not_a_string_must_raise
        with_engine_in_tmp_folder do |dir, engine|
          # Arrange
          directive = YamlDirectiveProcessor::Directives::Glob.new(engine)

          # Act & Assert
          error = assert_raises(StandardError) { directive.process(123) }
          assert_equal "Given element for $glob directive must be a string", error.message
        end
      end
    end
  end
end
