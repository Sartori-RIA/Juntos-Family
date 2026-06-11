# frozen_string_literal: true

namespace :demo do
  desc "Load demo accounts and sample events for presentations (development only)"
  task seed: :environment do
    Demo::Seed.call
  end
end
