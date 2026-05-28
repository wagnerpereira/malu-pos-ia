source "https://rubygems.org"

ruby file: ".tool-versions"

gem "rails", "~> 8.1.3"
gem "propshaft"
gem "sqlite3", ">= 2.1"
gem "puma", ">= 6.0"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"

gem "tzinfo-data", platforms: %i[windows jruby]

gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

gem "bootsnap", require: false
gem "thruster", require: false
gem "image_processing", "~> 1.2"

# Auth
gem "devise"
gem "devise-passwordless"
gem "pundit"

# UI / views
gem "view_component"
gem "simple_form"
gem "pagy", "~> 43"
gem "draper"
gem "breadcrumbs_on_rails"

# Dashboard
gem "chartkick"
gem "groupdate"

# Segurança / throttling
gem "rack-attack"

# HTTP client (OpenRouter)
gem "faraday"
gem "faraday-retry"

# Configuração
gem "dotenv-rails"

group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  gem "rspec-rails"
  gem "factory_bot_rails"
  gem "faker"
  gem "bundler-audit", require: false
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
  gem "standard", require: false
end

group :development do
  gem "web-console"
  gem "letter_opener_web"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
  gem "webmock", require: false
end
