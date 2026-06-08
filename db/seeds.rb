# frozen_string_literal: true

password = "password123"

ana = User.find_or_create_by!(email: "ana@example.com") do |user|
  user.name = "Ana Silva"
  user.password = password
  user.password_confirmation = password
end

Event.find_or_create_by!(user: ana, title: "Amigo Secreto de Natal") do |event|
  event.description = "Troca de presentes da família"
  event.event_on = Date.new(2026, 12, 20)
end

puts "Seeds loaded: demo user ana@example.com / #{password}"
