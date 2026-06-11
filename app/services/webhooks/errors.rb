module Webhooks
  class Error < StandardError
    attr_reader :status

    def initialize(message, status:)
      @status = status
      super(message)
    end
  end

  class UnknownProviderError < Error
    def initialize(provider)
      super("Unknown provider: #{provider}", status: :not_found)
    end
  end

  class UnknownAccountError < Error
    def initialize(account)
      super("Unknown account: #{account}", status: :not_found)
    end
  end

  class AuthenticationError < Error
    def initialize(message)
      super(message, status: :unauthorized)
    end
  end

  class InvalidFormatError < Error
    def initialize(message)
      super(message, status: :bad_request)
    end
  end

  class ValidationError < Error
    def initialize(message)
      super(message, status: :unprocessable_entity)
    end
  end
end
