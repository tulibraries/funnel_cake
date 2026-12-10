# frozen_string_literal: true

source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

gem "rails", "~> 8.1"

gem "base64", "0.3.0"
gem "blacklight", "~> 9.3"
gem "blacklight_oai_provider", github: "tulibraries/blacklight_oai_provider", tag: "v7.0.2-tul.1"
gem "bootsnap", ">= 1.1.0", require: false
gem "bootstrap"
gem "dartsass-rails", "~> 0.5"
gem "dotenv-rails"
gem "fieldhand"
gem "funnel_cake_index", github: "tulibraries/funnel_cake_index"
gem "importmap-rails", "~> 2.2"
gem "jquery-rails"
gem "okcomputer"
gem "pg"
gem "popper_js", ">= 2.11.8"
gem "propshaft", "~> 1.3"
gem "puma", "~> 8.1"
gem "rsolr", ">= 1.0", "< 4"
gem "turbolinks", "~> 5"
gem "twitter-typeahead-rails", "0.11.1"
gem "tzinfo-data", platforms: [:windows, :jruby]
gem "uglifier", ">= 1.3.0"
gem "uri", ">= 1.0.4"


group :development, :test do
  gem "byebug", platforms: [:mri, :windows]
  gem "pry-rails"
  gem "rubocop",  require: false
  gem "rubocop-rails", require: false
  gem "vcr"
  gem "json"
end

group :development do
  gem "listen", ">= 3.0.5", "< 3.11"
  gem "spring"
  gem "spring-watcher-listen", "~> 2.1.0"
  gem "sqlite3"
  gem "web-console", ">= 3.3.0"
end

group :test do
  gem "capybara", ">= 2.15"
  gem "cuprite"
  gem "launchy"
  gem "rspec"
  gem "rspec-rails"
  gem "simplecov", require: false
  gem "simplecov-lcov", require: false
  gem "webmock"
end

group :production do
  gem "dalli"
  gem "connection_pool"
end

gem "bot_challenge_page", "~> 1.2"
