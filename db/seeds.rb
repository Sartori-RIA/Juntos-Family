# frozen_string_literal: true

password = "password123"

lucas = User.find_or_create_by!(email: "lucas@example.com") do |user|
  user.name = "Lucas Sartori"
  user.preferred_locale = "en"
  user.password = password
  user.password_confirmation = password
end

Event.find_or_create_by!(user: lucas, title: "Christmas Secret Santa") do |event|
  event.description = "Family gift exchange"
  event.event_on = Date.new(2026, 12, 20)
end

puts "Seeds loaded: demo user lucas@example.com / #{password}"
