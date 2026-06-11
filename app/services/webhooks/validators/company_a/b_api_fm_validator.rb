module Webhooks
  module Validators
    module CompanyA

      class BApiFmValidator

        REQUIRED_FIELDS = %w[
          order_id
          status
        ]

        def initialize(payload)
          @payload = payload
        end

        def validate!

          missing =
            REQUIRED_FIELDS - @payload.keys

          return if missing.empty?

          raise ValidationError.new(
            "Missing required fields: #{missing.join(', ')}"
          )
        end
      end
    end
  end
end
