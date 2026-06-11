# README

Key points - 
1. Single Dynamic Route - No change for new vendor
2. Fix controller - No change for new vendor
3. Reusable component - parser, authenticator, validator
4. Make a registry changes as per need and anytime update it without need to touch the flow.
5. More readable structure even added thousands of vendors and different accounts.
6. Easy to add specs, unit testing and integration testing.


Folder struture - 

```

app/

controllers/
  webhooks_controller.rb

services/

  webhooks/

    gateway.rb

    configuration.rb

    processor_registry.rb

    validator_registry.rb

    parser_registry.rb

    authenticator_registry.rb

    authenticators/
      bearer_token_authenticator.rb

    parsers/
      json_parser.rb
      xml_parser.rb
      csv_parser.rb

    validators/

      company_a/
        b_api_fm_validator.rb
        b_api_mm_validator.rb

    processors/

      company_a/
        b_api_fm_processor.rb
        b_api_mm_processor.rb

config/

  webhooks.yml

```
