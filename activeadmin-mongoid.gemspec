lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'active_admin/mongoid/version'

Gem::Specification.new do |gem|
  gem.authors       = ['Elia Schito', 'Nic Boie', 'JD Guzman', 'Grzegorz Jakubiak']
  gem.email         = ['elia@schito.me']
  gem.description   = %q{ActiveAdmin hacks to support Mongoid (some ActiveAdmin features are disabled)}
  gem.summary       = %q{ActiveAdmin hacks to support Mongoid}
  gem.homepage      = 'https://github.com/activeadmin/activeadmin-mongoid'

  gem.executables   = `git ls-files -- bin/*`.split("\n").map { |f| File.basename(f) }
  gem.files         = `git ls-files`.split("\n")
  gem.test_files    = `git ls-files -- {test,spec,features}/*`.split("\n")
  gem.name          = 'activeadmin-mongoid'
  gem.require_paths = ['lib']
  gem.version       = ActiveAdmin::Mongoid::VERSION
  gem.license       = 'MIT'

  gem.required_ruby_version = '>= 3.1'

  gem.add_runtime_dependency 'mongoid',     '>= 7.0', '< 9'
  gem.add_runtime_dependency 'activeadmin', '~> 2.0'
  gem.add_runtime_dependency 'csv' # the CSV builder; no longer a default gem from Ruby 3.4
  gem.add_runtime_dependency 'kaminari-mongoid'
  gem.add_runtime_dependency 'jquery-rails'
  gem.add_runtime_dependency 'sass-rails', ['>= 3.1.4']

  gem.add_development_dependency 'rspec-rails', '~> 6.1'
end
