# frozen_string_literal: true

Rack::Attack.enabled = !Rails.env.test?

if Rails.env.test?
  Rack::Attack.cache.store = ActiveSupport::Cache::MemoryStore.new
end

module RackAttack
  module_function

  def self.throttle_key_for_ip(request)
    request.ip
  end

  def self.throttle_key_for_email(request)
    request.params.dig("user", "email").to_s.strip.downcase.presence
  end
end

Rack::Attack.throttled_responder = lambda do |request|
  match_data = request.env["rack.attack.match_data"]
  retry_after = match_data[:period] if match_data

  headers = { "Content-Type" => "text/plain" }
  headers["Retry-After"] = retry_after.to_s if retry_after

  [ 429, headers, [ I18n.t("errors.rate_limit.exceeded") ] ]
end

Rack::Attack.throttle("requests/ip", limit: 300, period: 5.minutes) do |request|
  RackAttack.throttle_key_for_ip(request) unless request.path.start_with?("/assets", "/rails/active_storage")
end

Rack::Attack.throttle("logins/ip", limit: 10, period: 20.seconds) do |request|
  if request.post? && request.path == "/users/sign_in"
    RackAttack.throttle_key_for_ip(request)
  end
end

Rack::Attack.throttle("signups/ip", limit: 5, period: 1.hour) do |request|
  if request.post? && request.path == "/users"
    RackAttack.throttle_key_for_ip(request)
  end
end

Rack::Attack.throttle("password_resets/email", limit: 5, period: 1.hour) do |request|
  if request.post? && request.path == "/users/password"
    RackAttack.throttle_key_for_email(request) || RackAttack.throttle_key_for_ip(request)
  end
end

Rack::Attack.throttle("invites/ip", limit: 60, period: 1.minute) do |request|
  if (request.get? || request.head?) && request.path.start_with?("/invites/")
    RackAttack.throttle_key_for_ip(request)
  end
end

Rack::Attack.throttle("invite_updates/ip", limit: 30, period: 1.minute) do |request|
  if request.patch? && request.path.start_with?("/invites/")
    RackAttack.throttle_key_for_ip(request)
  end
end

Rack::Attack.throttle("wishlist_items/ip", limit: 30, period: 1.minute) do |request|
  if request.post? && request.path.match?(%r{\A/invites/[^/]+/wishlist_items\z})
    RackAttack.throttle_key_for_ip(request)
  end
end

Rack::Attack.throttle("account_deletions/ip", limit: 3, period: 1.hour) do |request|
  if request.delete? && request.path == "/account"
    RackAttack.throttle_key_for_ip(request)
  end
end

Rack::Attack.blocklist("bad_user_agents") do |request|
  request.user_agent.present? && request.user_agent.match?(/sqlmap|nikto|masscan/i)
end
