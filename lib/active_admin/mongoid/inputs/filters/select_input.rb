require 'active_admin/inputs/filters/select_input'

class ActiveAdmin::Inputs::Filters::SelectInput
  # ActiveAdmin builds this from reflection.association_primary_key, which Mongoid associations
  # don't have. belongs_to filters search the foreign key on the document itself; other
  # associations search the related document's id, which ransack-mongoid resolves through the
  # association.
  def searchable_method_name
    if searchable_has_many_through?
      "#{reflection.through_reflection.name}_#{reflection.foreign_key}"
    elsif reflection&.macro == :belongs_to
      reflection.key
    elsif reflection
      "#{method}_id"
    else
      method
    end
  end

  def input_name
    return method if seems_searchable?

    searchable_method_name&.to_s + (multiple? ? '_in' : '_eq')
  end
end
