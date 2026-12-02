require 'active_admin/engine'

# to_prepare, not an initializer: ResourceController inherits from InheritedResources::Base,
# which lives in that gem's app/controllers and can't be autoloaded during initialization
# on Rails 7.
ActiveAdmin::Engine.config.to_prepare do
  ActiveAdmin::ResourceController.class_eval do
    # No params: ActiveAdmin assigns resource_params right after building, and passing them here
    # too assigned relation attributes twice.
    def build_new_resource
      scoped_collection.send(method_for_build)
    end

    # ActiveAdmin 3 wraps this in ActiveRecord::Base.transaction and raises
    # ActiveRecord::Rollback, which don't exist without ActiveRecord. Same as ActiveAdmin 2.
    def update_resource(object, attributes)
      object = assign_attributes(object, attributes)

      run_update_callbacks object do
        save_resource(object)
      end
    end
  end
end
