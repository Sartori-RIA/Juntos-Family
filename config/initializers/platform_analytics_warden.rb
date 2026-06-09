Warden::Manager.after_authentication do |user, auth, _opts|
  next unless user.is_a?(User)

  PlatformAnalytics.track("user.signed_in", user: user, request: auth.request)
rescue StandardError => e
  Rails.error.report(e)
end
