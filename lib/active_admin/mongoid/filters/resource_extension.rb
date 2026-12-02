require 'active_admin/filters/resource_extension'

module ActiveAdmin::Filters::ResourceExtension
  def default_association_filters
    if resource_class.respond_to?(:reflect_on_all_associations)
      # Only associations whose key this document stores can be filtered (not embedded ones,
      # has_many or has_one).
      filterable = resource_class.reflect_on_all_associations.select(&:key_stored_on_document?)
      poly, not_poly = filterable.partition { |r| r.macro == :belongs_to && r.options[:polymorphic] }

      filters = poly.map(&:foreign_key) + not_poly.map(&:name)
      filters.map &:to_sym
    else
      []
    end
  end
end
