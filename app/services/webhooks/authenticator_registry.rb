module Webhooks
  class AuthenticatorRegistry

    AUTHENTICATORS = {
      "bearer" => Authenticators::BearerTokenAuthenticator,
    }.freeze

    def self.fetch(auth_type)
      AUTHENTICATORS.fetch(auth_type)
    end
  end
end
