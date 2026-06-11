module Webhooks
  module Authenticators
    class BearerTokenAuthenticator
      def initialize(request)
        @request = request
      end

      def authenticate!
        auth_header = @request.headers["Authorization"]
        unless auth_header&.start_with?("Bearer ")
          raise Webhooks::AuthenticationError.new("Missing or invalid Authorization header")
        end

        token = auth_header.split(" ").last

        valid_token = ENV.fetch("companyA", "webhooks_secret_token")
        unless valid_token == token
          raise Webhooks::AuthenticationError.new("Invalid bearer token")
        end
      end
    end
  end
end
