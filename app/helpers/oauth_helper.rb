module OauthHelper
  def google_oauth_enabled?
    ENV["GOOGLE_OAUTH_CLIENT_ID"].present? && ENV["GOOGLE_OAUTH_CLIENT_SECRET"].present?
  end
end
