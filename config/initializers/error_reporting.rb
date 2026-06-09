return if ENV["SECRET_KEY_BASE_DUMMY"].present?

if Rails.env.production?
  Rails.application.config.after_initialize do
    Rails.error.subscribe(Juntos::ErrorLoggerSubscriber.new)
  end
end
