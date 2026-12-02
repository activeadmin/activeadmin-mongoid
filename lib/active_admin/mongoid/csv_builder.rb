module ActiveAdmin
  class CSVBuilder
    def build(controller, csv)
      columns      = exec_columns controller.view_context
      options      = ActiveAdmin.application.csv_options.merge self.options
      bom          = options.delete :byte_order_mark
      column_names = options.delete(:column_names) { true }
      csv_options  = options.except :encoding_options, :humanize_name

      csv << bom if bom

      if column_names
        csv << CSV.generate_line(columns.map { |c| encode c.name, options }, **csv_options)
      end

      # Not ActiveAdmin's in_paginated_batches: it wraps the loop in ActiveRecord::Base.uncached,
      # and ActiveRecord isn't loaded in a Mongoid app. Skip Mongo's query cache the same way, so a
      # large export doesn't keep every page cached until the request ends.
      query_cache = defined?(::Mongo::QueryCache) ? ::Mongo::QueryCache : ::Mongoid::QueryCache
      query_cache.uncached do
        (1..controller.send(:paginated_collection).total_pages).each do |page|
          controller.send(:paginated_collection, page).each do |resource|
            resource = controller.send :apply_decorator, resource
            csv << CSV.generate_line(build_row(resource, columns, options), **csv_options)
          end
        end
      end

      csv
    end
  end
end
