# frozen_string_literal: true

module Demo
  class Seed
    PASSWORD = "password123"

    EVENT_CHRISTMAS_2026 = "Christmas 2026"
    EVENT_FAMILY = "Sartori Family Christmas"
    LEGACY_EVENT_TITLES = [
      EVENT_CHRISTMAS_2026,
      EVENT_FAMILY,
      "Natal 2026",
      "Natal da Família Sartori",
      "Amigo Secreto de Natal"
    ].freeze

    ACCOUNTS = {
      organizer: { email: "lucas@example.com", name: "Lucas Sartori" },
      ana: { email: "ana@example.com", name: "Ana Silva" },
      joao: { email: "joao@example.com", name: "John Santos" },
      maria: { email: "maria@example.com", name: "Maria Oliveira" }
    }.freeze

    WISHLIST_ITEMS = [
      "The Lord of the Rings special edition",
      "Xbox controller",
      "Italian moka pot"
    ].freeze

    def self.call
      new.call
    end

    def call
      raise "demo:seed only runs in development" unless Rails.env.development?

      users = nil
      natal_2026 = nil
      familia = nil

      ActiveRecord::Base.transaction do
        users = create_users!
        reset_demo_events!(users[:organizer])
        natal_2026 = create_christmas_2026_event!(users)
        familia = create_family_event!(users)
      end

      seed_wishlist!(familia.participants.find_by!(email: users[:organizer].email))
      print_cheatsheet(users, natal_2026, familia)
    end

    private

    def create_users!
      ACCOUNTS.transform_values do |attrs|
        User.find_or_initialize_by(email: attrs[:email]).tap do |user|
          user.name = attrs[:name]
          user.preferred_locale = "en"
          user.password = PASSWORD
          user.password_confirmation = PASSWORD
          user.save!
        end
      end
    end

    def reset_demo_events!(organizer)
      organizer.events.where(title: LEGACY_EVENT_TITLES).destroy_all
    end

    def create_christmas_2026_event!(users)
      event = users[:organizer].events.create!(
        title: EVENT_CHRISTMAS_2026,
        description: "Family year-end celebration. Secret Santa draw on December 15.",
        event_on: Date.new(2026, 12, 24),
        gift_budget_max: 150
      )

      roster = [
        { name: "Ana Silva", email: users[:ana].email, rsvp_status: :confirmed, user: users[:ana] },
        { name: "John Santos", email: users[:joao].email, rsvp_status: :confirmed, user: users[:joao] },
        { name: "Maria Oliveira", email: users[:maria].email, rsvp_status: :pending, user: users[:maria] },
        { name: "Carlos Mendes", email: "carlos@demo.juntos", rsvp_status: :confirmed },
        { name: "Fernanda Lima", email: "fernanda@demo.juntos", rsvp_status: :confirmed },
        { name: "Ricardo Alves", email: "ricardo@demo.juntos", rsvp_status: :maybe },
        { name: "Patricia Rocha", email: "patricia@demo.juntos", rsvp_status: :confirmed },
        { name: "Beatriz Nunes", email: "beatriz@demo.juntos", rsvp_status: :pending },
        { name: "Diego Costa", email: "diego@demo.juntos", rsvp_status: :confirmed },
        { name: "Camila Souza", email: "camila@demo.juntos", rsvp_status: :confirmed },
        { name: "Rafael Dias", email: "rafael@demo.juntos", rsvp_status: :pending },
        { name: "Juliana Pires", email: "juliana@demo.juntos", rsvp_status: :confirmed }
      ]

      roster.each { |attrs| create_participant!(event, **attrs) }
      event
    end

    def create_family_event!(users)
      event = users[:organizer].events.create!(
        title: EVENT_FAMILY,
        description: "Sartori family Secret Santa — in-person gathering on Christmas Eve.",
        event_on: Date.new(2026, 12, 24),
        gift_budget_max: 200
      )

      roster = [
        { name: "Lucas Sartori", email: users[:organizer].email, rsvp_status: :confirmed, user: users[:organizer] },
        { name: "Ana Silva", email: users[:ana].email, rsvp_status: :confirmed, user: users[:ana] },
        { name: "John Santos", email: users[:joao].email, rsvp_status: :confirmed, user: users[:joao] },
        { name: "Maria Oliveira", email: users[:maria].email, rsvp_status: :confirmed, user: users[:maria] },
        { name: "Pedro Mendes", email: "pedro@demo.juntos", rsvp_status: :pending },
        { name: "Carlos Mendes", email: "carlos.familia@demo.juntos", rsvp_status: :confirmed },
        { name: "Fernanda Lima", email: "fernanda.familia@demo.juntos", rsvp_status: :confirmed },
        { name: "Ricardo Alves", email: "ricardo.familia@demo.juntos", rsvp_status: :confirmed },
        { name: "Patricia Rocha", email: "patricia.familia@demo.juntos", rsvp_status: :confirmed },
        { name: "Beatriz Nunes", email: "beatriz.familia@demo.juntos", rsvp_status: :confirmed },
        { name: "Diego Costa", email: "diego.familia@demo.juntos", rsvp_status: :confirmed },
        { name: "Camila Souza", email: "camila.familia@demo.juntos", rsvp_status: :confirmed },
        { name: "Rafael Dias", email: "rafael.familia@demo.juntos", rsvp_status: :confirmed },
        { name: "Juliana Pires", email: "juliana.familia@demo.juntos", rsvp_status: :confirmed },
        { name: "Sofia Martins", email: "sofia.familia@demo.juntos", rsvp_status: :confirmed }
      ]

      participants = roster.map { |attrs| create_participant!(event, **attrs) }

      draw = event.create_draw!
      pairs = DrawServices::AssignmentGenerator.new(event).call
      pairs.each do |pair|
        draw.assignments.create!(giver: pair[:giver], receiver: pair[:receiver])
      end
      draw.complete!

      maria = participants.find { |participant| participant.email == users[:maria].email }
      lucas = participants.find { |participant| participant.email == users[:organizer].email }
      ensure_giver_draws_receiver!(draw, giver: maria, receiver: lucas)

      event
    end

    def create_participant!(event, name:, email:, rsvp_status:, user: nil)
      event.participants.create!(
        name: name,
        email: email,
        rsvp_status: rsvp_status,
        user: user
      )
    end

    def seed_wishlist!(participant)
      # Items may be created before draw completes; after_commit runs at transaction
      # end when the event is already drawn, which would enqueue debounced jobs.
      WishlistItem.skip_callback(:commit, :after, :schedule_wishlist_update_notification)

      wishlist = participant.wishlist || participant.create_wishlist!
      wishlist.items.destroy_all

      WISHLIST_ITEMS.each do |description|
        wishlist.items.create!(description: description)
      end
    ensure
      WishlistItem.set_callback(:commit, :after, :schedule_wishlist_update_notification)
    end

    def ensure_giver_draws_receiver!(draw, giver:, receiver:)
      giver_assignment = draw.assignments.find_by!(giver: giver)
      return if giver_assignment.receiver_id == receiver.id

      receiver_assignment = draw.assignments.find_by!(receiver: receiver)
      previous_receiver = giver_assignment.receiver

      giver_assignment.update!(receiver: receiver)
      receiver_assignment.update!(receiver: previous_receiver)
    end

    def print_cheatsheet(users, natal_2026, familia)
      host = Rails.application.config.action_mailer.default_url_options[:host] || "localhost:3000"
      protocol = Rails.application.config.force_ssl ? "https" : "http"
      base = "#{protocol}://#{host}"

      pedro = familia.participants.find_by!(email: "pedro@demo.juntos")
      maria = familia.participants.find_by!(email: users[:maria].email)
      lucas = familia.participants.find_by!(email: users[:organizer].email)

      puts "\n#{'=' * 72}"
      puts "JUNTOS — demo data loaded"
      puts "=" * 72
      puts "\nPassword for every account: #{PASSWORD}\n"

      ACCOUNTS.each_value do |account|
        puts "  • #{account[:name].ljust(18)} #{account[:email]}"
      end

      puts "\n#{'-' * 72}"
      puts "1) Organizer dashboard — 12 participants (before the draw)"
      puts "-" * 72
      puts "  Login: #{users[:organizer].email}"
      puts "  URL:   #{base}/events/#{natal_2026.id}"
      puts "  Screen: #{natal_2026.title} · #{natal_2026.participants.count} participants"
      puts "          Ana and John confirmed · Maria pending"

      puts "\n#{'-' * 72}"
      puts "2) Public invite — 15 participants, no RSVP yet"
      puts "-" * 72
      puts "  Guest: Pedro Mendes (no login)"
      puts "  URL:   #{base}/invites/#{pedro.invite_token}"

      puts "\n#{'-' * 72}"
      puts "3) Lucas's wishlist"
      puts "-" * 72
      puts "  Login: #{users[:organizer].email}  →  My invites  →  #{familia.title}"
      puts "  URL:   #{base}/invites/#{lucas.invite_token}"
      puts "  Items: #{WISHLIST_ITEMS.join(' · ')}"

      puts "\n#{'-' * 72}"
      puts "4) Draw result — Maria drew Lucas"
      puts "-" * 72
      puts "  Login: #{users[:maria].email}"
      puts "  URL:   #{base}/invites/#{maria.invite_token}"
      puts "  My invites: #{base}/my/invites"

      puts "\n#{'-' * 72}"
      puts "Re-run: bin/rails demo:seed"
      puts "#{'=' * 72}\n"
    end
  end
end
