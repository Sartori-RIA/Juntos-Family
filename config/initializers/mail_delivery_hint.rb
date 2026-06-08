if Rails.env.development?
  Rails.application.config.after_initialize do
    next unless ActionMailer::Base.delivery_method == :file

    host = ENV.fetch("MAILCATCHER_HOST", "localhost")
    port = ENV.fetch("MAILCATCHER_PORT", 1025).to_i

    begin
      socket = TCPSocket.new(host, port)
      socket.close

      Rails.logger.warn(
        "[mail] MailCatcher is running on #{host}:#{port} but MAILCATCHER=1 is not set. " \
        "Emails are saved to tmp/mail/. Copy .env.example to .env and restart the server."
      )
    rescue Errno::ECONNREFUSED, Errno::EHOSTUNREACH, IOError
      # MailCatcher not running — file delivery is the expected fallback.
    end
  end
end
