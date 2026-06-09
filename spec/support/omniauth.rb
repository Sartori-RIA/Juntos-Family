OmniAuth.config.test_mode = true

RSpec.configure do |config|
  config.before do
    OmniAuth.config.mock_auth[:google_oauth2] = nil
    OmniAuth.config.mock_auth[:google_calendar] = nil
  end
end

def mock_google_oauth(email:, uid: "google-uid-1", name: "Google User", verified: true)
  OmniAuth.config.mock_auth[:google_oauth2] = OmniAuth::AuthHash.new(
    provider: UserIdentity::GOOGLE_PROVIDER,
    uid: uid,
    info: {
      email: email,
      name: name,
      email_verified: verified
    }
  )
end

def mock_google_calendar_oauth(email:, uid: "google-uid-1", access_token: "access-token", refresh_token: "refresh-token",
                               expires_at: 1.hour.from_now.to_i, verified: true)
  OmniAuth.config.mock_auth[:google_calendar] = OmniAuth::AuthHash.new(
    provider: "google_calendar",
    uid: uid,
    info: {
      email: email,
      email_verified: verified
    },
    credentials: OmniAuth::AuthHash.new(
      token: access_token,
      refresh_token: refresh_token,
      expires_at: expires_at
    )
  )
end
