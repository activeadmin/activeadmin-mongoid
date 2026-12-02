Mongoid::Association::Relatable.module_eval do
  def macro
    self.class.name.split('::').last.underscore.to_sym
  end

  def embeds?
    [:embeds_one, :embeds_many].include?(macro)
  end

  # Whether the association's key is stored in this document, so it can be filtered on.
  # has_many and has_one keep theirs in the related document.
  def key_stored_on_document?
    [:belongs_to, :has_and_belongs_to_many].include?(macro)
  end

  def foreign_key
    return if embeds?
    foreign_key.to_sym rescue nil
  end
end
