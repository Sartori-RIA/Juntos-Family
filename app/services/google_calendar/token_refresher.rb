# frozen_string_literal: true

module GoogleCalendar
  class TokenRefresher
    def initialize(user)
      @user = user
      @credential = user.google_calendar_credential
    end

    def signet_client
      raise GoogleCalendar::NotAuthorizedError unless @credential

      client = Signet::OAuth2::Client.new(
        client_id: ENV.fetch("GOOGLE_OAUTH_CLIENT_ID", "test-client-id"),
        client_secret: ENV.fetch("GOOGLE_OAUTH_CLIENT_SECRET", "test-client-secret"),
        token_credential_uri: "https://oauth2.googleapis.com/token",
        access_token: @credential.access_token,
        refresh_token: @credential.refresh_token,
        expires_at: @credential.expires_at&.to_i
      )

      refresh_if_needed!(client)
      client
    end

    private

    def refresh_if_needed!(client)
      return unless @credential.expired?

      client.refresh!
      @credential.update!(
        access_token: client.access_token,
        expires_at: client.expires_at ? Time.zone.at(client.expires_at) : nil
      )
    end
  end
end
