source 'https://rubygems.org'

gemspec

# CI picks the versions; see .github/workflows/tests.yml.
gem 'rails', "~> #{ENV.fetch('RAILS_VERSION', '7.0')}.0"
gem 'mongoid', "~> #{ENV.fetch('MONGOID_VERSION', '8.1')}.0"

gem 'devise', '~> 4.0' # ActiveAdmin 2 requires < 5
gem 'jquery-rails'
gem 'jquery-ui-rails'

group :test do
  gem 'capybara'
  gem 'launchy'
  gem 'simplecov', require: false
end

group :lint do
  gem 'rubocop', '0.80.0'
end
