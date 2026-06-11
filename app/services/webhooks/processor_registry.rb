module Webhooks
  class ProcessorRegistry

    PROCESSORS = {
      ["company_a", "b_api_fm"] =>
        Processors::CompanyA::BApiFmProcessor,

      ["company_a", "b_api_mm"] =>
        Processors::CompanyA::BApiMmProcessor
    }

    def self.fetch(provider, processor)
      PROCESSORS.fetch(
        [provider.to_s, processor.to_s]
      )
    end
  end
end
