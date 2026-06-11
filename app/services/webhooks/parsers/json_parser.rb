module Webhooks
  module Parsers

    class JsonParser

      def initialize(body)
        @body = body
      end

      def parse
        JSON.parse(@body)
      rescue JSON::ParserError
        raise InvalidFormatError.new(
          "Invalid JSON payload"
        )
      end
    end
  end
end
