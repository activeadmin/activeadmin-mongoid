require 'active_admin/engine'

# to_prepare, not an initializer: ResourceController inherits from InheritedResources::Base,
# which lives in that gem's app/controllers and can't be autoloaded during initialization
# on Rails 7.
ActiveAdmin::Engine.config.to_prepare do
  ActiveAdmin::ResourceController.class_eval do
    def build_new_resource
      scoped_collection.send(
        method_for_build,
        # *resource_params
      )
    end
  end
end
