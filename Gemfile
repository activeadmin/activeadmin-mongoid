source 'https://rubygems.org'

gemspec

# CI picks the versions; see .github/workflows/tests.yml.
gem 'rails', "~> #{ENV.fetch('RAILS_VERSION', '8.0')}.0"
gem 'mongoid', "~> #{ENV.fetch('MONGOID_VERSION', '8.1')}.0"

# Devise 5 sign-in fails in the test app on Rails 7.0 and 7.1: the password parameter reaches
# Devise's strategy empty. Devise 4.9 works there, and Devise 5 works on Rails 7.2+.
gem 'devise', ENV.fetch('RAILS_VERSION', '8.0').to_f < 7.2 ? '~> 4.9' : '>= 4.9'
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
