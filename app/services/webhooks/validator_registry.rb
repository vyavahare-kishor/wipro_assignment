module Webhooks
  class ValidatorRegistry

    VALIDATORS = {
      ["company_a", "b_api_fm"] =>
        Validators::CompanyA::BApiFmValidator,

      ["company_a", "b_api_mm"] =>
        Validators::CompanyA::BApiMmValidator
    }

    def self.fetch(provider, validator)
      VALIDATORS.fetch([provider.to_s, validator.to_s])
    end
  end
end
