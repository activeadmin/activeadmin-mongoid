# Rails 6.1 relies on concurrent-ruby to load Logger, which concurrent-ruby 1.3.5 stopped doing.
require 'logger'
ENV['BUNDLE_GEMFILE'] ||= File.expand_path('../Gemfile', __dir__)

require 'bundler/setup' # Set up gems listed in the Gemfile.
