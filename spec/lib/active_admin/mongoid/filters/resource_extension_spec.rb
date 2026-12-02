require 'spec_helper'

describe ActiveAdmin::Filters::ResourceExtension do
  # Rails 8 draws routes lazily, and ActiveAdmin registers its resources while drawing them.
  before(:all) { Rails.application.try(:reload_routes_unless_loaded) }

  def default_association_filters(klass)
    ActiveAdmin.application.namespace(:admin).resource_for(klass).send(:default_association_filters)
  end

  it 'includes associations whose key the document stores' do
    expect(default_association_filters(Post)).to include(:admin_user, :other_user, :editors)
  end

  it 'leaves out has_many associations, whose keys are in the related documents' do
    expect(default_association_filters(AdminUser)).not_to include(:posts)
  end

  it 'leaves out embedded associations' do
    expect(default_association_filters(Post)).not_to include(:author)
  end
end
