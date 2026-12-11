class CategoriesController < ApplicationController
  def index
    @categories = Category.where(parent_id: nil).includes(:sub_categories).order(:name)
  end

  def books
    @category = Category.find(params[:id])
    ids = [ @category.id ] + @category.sub_categories.ids
    @products = Product.where(category_id: ids).includes(:category).with_attached_image.order(:title)
  end
end
