module GoogleOauthLinkSession
  extend ActiveSupport::Concern

  EXPIRY = 10.minutes

  private

  def store_pending_google_oauth!(auth)
    session[:google_oauth_link] = {
      "provider" => UserIdentity::GOOGLE_PROVIDER,
      "uid" => auth.uid.to_s,
      "email" => auth.info.email.to_s.strip.downcase,
      "stored_at" => Time.current.to_i
    }
  end

  def pending_google_oauth
    data = session[:google_oauth_link].presence
    return if data.blank?

    stored_at = Time.zone.at(data["stored_at"].to_i)
    return if stored_at < EXPIRY.ago

    data
  end

  def clear_pending_google_oauth!
    session.delete(:google_oauth_link)
  end
end
