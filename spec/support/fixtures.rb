module FixtureRegistry
  extend ActiveSupport::Concern

  included do
    fixtures :all
  end
end

RSpec.configure do |config|
  config.include ActiveRecord::TestFixtures
  config.fixture_paths = [ Rails.root.join("spec/fixtures") ]
  config.use_transactional_fixtures = true

  config.include FixtureRegistry, type: :model
  config.include FixtureRegistry, type: :request
end
