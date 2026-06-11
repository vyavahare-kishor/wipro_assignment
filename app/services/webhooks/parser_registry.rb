module Webhooks
  class ParserRegistry

    PARSERS = {
      "json" => Parsers::JsonParser,
      "xml" => Parsers::XmlParser,
    }.freeze

    def self.fetch(parser_type)
      PARSERS.fetch(parser_type)
    end
  end
end
