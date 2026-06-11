class WebhooksController < ApplicationController
  def receive
    provider = params[:provider]
    account = params[:account]

    # Process the webhook payload as needed
    # For example, you can log it or trigger specific actions based on the provider and account
    Rails.logger.info "Received webhook from #{provider} for account #{account}: #{request}"
    result = Webhook::Gateway.new(provider: provider, account: account, request: request).call

    render json: result, status: :ok
  rescue Webhook::Error => e
    render json: {
      success: false,
      error: e.message }, status: e.status
  end
end
