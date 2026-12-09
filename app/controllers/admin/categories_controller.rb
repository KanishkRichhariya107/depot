class Admin::CategoriesController < ApplicationController
  before_action :require_admin
  def index
    @categories = Category.includes(:parent, :sub_categories).order(:name)
  end
end
