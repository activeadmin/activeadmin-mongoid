module ActiveAdmin
  module Helpers
    module Collection

      alias original_collection_size collection_size
      original_collection_size = instance_method(:collection_size)

      def collection_size(collection = nil)
        collection ||= self.collection
        if collection.is_a?(::Mongoid::Criteria)
          # Count in the database instead of loading the documents. Mongoid's count ignores the
          # criteria's skip and limit, so pass them to get the size of the current page.
          collection.count(collection.options.slice(:skip, :limit))
        else
          original_collection_size(collection)
        end
      end

    end
  end
end
