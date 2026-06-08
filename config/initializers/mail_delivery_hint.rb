if Rails.env.development?
  Rails.application.config.after_initialize do
    next unless ENV["MAILCATCHER"] == "1"

    host = ENV.fetch("MAILCATCHER_HOST", "localhost")
    port = ENV.fetch("MAILCATCHER_PORT", 1025).to_i

    begin
      socket = TCPSocket.new(host, port)
      socket.close
    rescue Errno::ECONNREFUSED, Errno::EHOSTUNREACH, IOError, SocketError => e
      Rails.logger.warn(
        "[mail] MAILCATCHER=1 but nothing is listening on #{host}:#{port} (#{e.class}). " \
        "Run: docker compose up -d mailcatcher. " \
        "Docker web uses MAILCATCHER_HOST=mailcatcher; local bin/dev uses localhost."
      )
    end
  end
end
