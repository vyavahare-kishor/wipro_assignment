module Webhooks
  class Configuration

    def self.provider!(provider)
      config.fetch(provider.to_s) { raise Webhooks::UnknownProviderError.new(provider) }
    end

    def self.config
      @config ||= Rails.application.config_for(:webhooks).deep_stringify_keys
    end
  end
end
