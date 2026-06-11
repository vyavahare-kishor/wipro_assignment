module Webhooks
  module Processors
    module CompanyA

      class BApiFmProcessor

        def initialize(payload)
          @payload = payload
        end

        def process
          Rails.logger.info(
            "Processing FM payload #{@payload}"
          )

          true
        end
      end
    end
  end
end
