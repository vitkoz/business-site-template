# frozen_string_literal: true

# Loads branding and copy from +site_config.yml+ at the project root.
class SiteConfig
  FILENAME = "site_config.yml"

  class << self
    def data
      @data ||= load_yaml
    end

    def reload!
      @data = nil
      data
    end

    private

    def load_yaml
      path = Rails.root.join(FILENAME)
      raise "Missing #{path}. Copy from README or restore site_config.yml." unless path.file?

      YAML.load_file(path).deep_symbolize_keys
    end
  end
end
