module Webhooks
  module Parsers

    class XmlParser

      def initialize(body)
        @body = body
      end

      def parse
        Hash.from_xml(@body)
      rescue StandardError
        raise InvalidFormatError.new(
          "Invalid XML payload"
        )
      end
    end
  end
end
