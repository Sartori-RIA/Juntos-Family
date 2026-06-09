OmniAuth.config.test_mode = true

RSpec.configure do |config|
  config.before do
    OmniAuth.config.mock_auth[:google_oauth2] = nil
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
