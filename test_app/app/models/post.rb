class Post
  include Mongoid::Document
  include Mongoid::Timestamps

  field :title
  field :body
  field :view_count, type: ::Integer, default: 0
  belongs_to :admin_user
  belongs_to :other_user, class_name: 'AdminUser'
  has_and_belongs_to_many :editors, class_name: 'AdminUser', inverse_of: nil

  embeds_one :author
  field :'author.city.name'

end
