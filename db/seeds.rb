# frozen_string_literal: true

password = "password123"

lucas = User.find_or_create_by!(email: "lucas@example.com") do |user|
  user.name = "Lucas Sartori"
  user.password = password
  user.password_confirmation = password
end

Event.find_or_create_by!(user: lucas, title: "Amigo Secreto de Natal") do |event|
  event.description = "Troca de presentes da família"
  event.event_on = Date.new(2026, 12, 20)
end

puts "Seeds loaded: demo user lucas@example.com / #{password}"
