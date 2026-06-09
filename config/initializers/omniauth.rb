# frozen_string_literal: true

Rails.application.config.middleware.use OmniAuth::Builder do
  next unless Rails.env.test? || (ENV["GOOGLE_OAUTH_CLIENT_ID"].present? && ENV["GOOGLE_OAUTH_CLIENT_SECRET"].present?)

  provider :google_oauth2,
           ENV.fetch("GOOGLE_OAUTH_CLIENT_ID", "test-client-id"),
           ENV.fetch("GOOGLE_OAUTH_CLIENT_SECRET", "test-client-secret"),
           scope: "email,profile",
           prompt: "select_account"
end

OmniAuth.config.allowed_request_methods = [ :post ]
OmniAuth.config.silence_get_warning = true
