class StoreController < ApplicationController
  allow_unauthenticated_access
  include CurrentCart
  before_action :set_cart
  def index
    if params[:set_locale]
      redirect_to store_index_url(locale: params[:set_locale])
    else
      @products = Product.order(:title)
      @averages   = Rating.group(:product_id).average(:value)
      @my_ratings = authenticated? ? Current.user.ratings.pluck(:product_id, :value).to_h : {}
    end
  end
end
