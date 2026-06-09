# frozen_string_literal: true

module Juntos
  class ErrorLoggerSubscriber
    def report(error, handled:, severity:, context:, source: nil)
      label = [ severity, source ].compact.join(" ")
      Rails.logger.error("[error] #{label}: #{error.class}: #{error.message}")
    rescue StandardError => e
      Rails.logger.fatal("ErrorLoggerSubscriber failed: #{e.class}: #{e.message}")
    end
  end
end
