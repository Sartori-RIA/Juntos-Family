# frozen_string_literal: true

Rails.application.config.middleware.use OmniAuth::Builder do
  next unless Rails.env.test? || (ENV["GOOGLE_OAUTH_CLIENT_ID"].present? && ENV["GOOGLE_OAUTH_CLIENT_SECRET"].present?)

  client_id = ENV.fetch("GOOGLE_OAUTH_CLIENT_ID", "test-client-id")
  client_secret = ENV.fetch("GOOGLE_OAUTH_CLIENT_SECRET", "test-client-secret")

  provider :google_oauth2,
           client_id,
           client_secret,
           scope: "email,profile",
           prompt: "select_account"

  provider :google_oauth2,
           client_id,
           client_secret,
           name: :google_calendar,
           scope: "email,profile,https://www.googleapis.com/auth/calendar.events",
           access_type: "offline",
           prompt: "consent"
end

OmniAuth.config.allowed_request_methods = [ :post ]
OmniAuth.config.silence_get_warning = true
