return if ENV["SECRET_KEY_BASE_DUMMY"].present?

if Rails.env.production?
  Rails.application.config.after_initialize do
    Rails.error.subscribe(->(event) do
      Rails.logger.error("[error] #{event.name}: #{event.message}")
    end)
  end
end
