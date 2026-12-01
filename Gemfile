source 'https://rubygems.org'

gemspec

# ransack-mongoid 0.x was never released to RubyGems. Pinned to the last commit that supports
# ransack 2.x, which ActiveAdmin 2 requires.
gem 'ransack-mongoid', git: 'https://github.com/riverock/ransack-mongoid', ref: 'f83ae55ea67fc0a0bca30158f3e04c49362f4464'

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
