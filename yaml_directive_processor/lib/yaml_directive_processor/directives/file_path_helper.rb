module YamlDirectiveProcessor
  module Directives
    module FilePathHelper
      private

      # Resolve the given path relatively to the folder of the yaml file currently processed
      def resolve_path(path)
        File.join(engine.current_yaml_folder_path, path)
      end
    end
  end
end
