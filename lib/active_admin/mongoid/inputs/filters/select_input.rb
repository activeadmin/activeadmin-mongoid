require 'active_admin/inputs/filters/select_input'

class ActiveAdmin::Inputs::Filters::SelectInput
  # ActiveAdmin builds this from reflection.association_primary_key, which Mongoid associations
  # don't have. Filter on the key the document stores instead (belongs_to and
  # has_and_belongs_to_many). has_many and has_one keep their keys in the related documents, so
  # a filter on them can't match anything.
  def searchable_method_name
    return method unless reflection
    return reflection.key if reflection.key_stored_on_document?

    raise ArgumentError, "Can't filter #{@object.klass} by #{method}: Mongoid #{reflection.macro} " \
                         "associations aren't stored in the document. Remove `filter :#{method}`."
  end

  def input_name
    return method if seems_searchable?

    searchable_method_name&.to_s + (multiple? ? '_in' : '_eq')
  end
end
