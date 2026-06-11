module Webhooks
  class Gateway
    def initialize(provider:, account:, request:)
      @provider = provider
      @account = account
      @request = request
    end

    def call
      # provider and account validation logic
      provider_config = Configuration.provider!(@provider)
      account_config = provider_config.fetch("accounts").fetch(@account.to_s)
        { raise Webhooks::UnknownAccountError.new(@account) }

      # content type validation
      validate_content_type(account_config)
      # authentication validation
      authenticate!(provider_config)
      # parse payload
      payload = parse_payload(provider_config)
      # payload format validation
      validate_payload!(account_config, payload)
      # schema validation
      # processor resolution
      # processing logic
      process_payload!(account_config, payload)
      # return result or raise errors as needed
    rescue Webhooks::Error => e
      raise e
    end

    private

    def validate_payload!(account_config, payload)
      ValidatorRegistry
        .fetch(
          @provider,
          account_config["validator"]
        )
        .new(payload)
        .validate!
    end

    def process_payload!(account_config, payload)
      ProcessorRegistry
        .fetch(
          @provider,
          account_config["processor"]
        )
        .new(payload)
        .process
    end


    def parse_payload(provider_config)
      ParserRegistry
        .fetch(provider_config["parser"])
        .new(@request.body.read)
        .parse
    end

    def authenticate!(provider_config)
      AuthenticatorRegistry
        .fetch(provider_config["auth_type"])
        .new(@request)
        .authenticate!
    end

    def validate_content_type(account_config)
      expected_content_type = account_config["content_type"]
      actual_content_type = @request.content_type

      unless actual_content_type == expected_content_type
        raise Webhooks::InvalidFormatError.new("Expected content type #{expected_content_type}, but got #{actual_content_type}")
      end
    end

  end
end
