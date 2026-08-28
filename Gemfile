source "https://rubygems.org"

gem "rails", "~> 8.1.3"
gem "propshaft"
gem "sqlite3", ">= 2.1"
gem "pg", "~> 1.5"
gem "puma", ">= 5.0"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"
gem "tailwindcss-rails", "~> 4.4"
gem "devise", "~> 5.0"
gem "devise-argon2", "~> 2.0"
gem "devise-i18n", "~> 1.15"
gem "cancancan", "~> 3.6"
gem "rack-attack", "~> 6.7"
gem "sentry-ruby", "~> 6.6"
gem "sentry-rails", "~> 6.7"
gem "rails-i18n", "~> 8.1"

gem "tzinfo-data", platforms: %i[ windows jruby ]

gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

gem "bootsnap", require: false
gem "kamal", require: false
gem "thruster", require: false
gem "image_processing", "~> 1.2"
gem "aws-sdk-s3", require: false
gem "resend", "~> 0.19"

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "bundler-audit", require: false
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
  gem "rspec-rails", "~> 8.0"
end

group :development do
  gem "foreman"
  gem "web-console"
  gem "bullet"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
  gem "simplecov", require: false
  gem "factory_bot_rails"
  gem "shoulda-matchers", "~> 7.0"
  gem "fuubar"
end

gem "dotenv-rails", "~> 3.2", group: :development

gem "simple_form", "~> 5.4"

gem "omniauth-google-oauth2", "~> 1.2"
gem "omniauth-rails_csrf_protection", "~> 2.0"

gem "ahoy_matey", "~> 5.5"

gem "csv", "~> 3.3"

gem "google-apis-calendar_v3", "~> 0.54.0"

gem "webmock", "~> 3.26", group: :test

gem "premailer-rails", "~> 1.12"
