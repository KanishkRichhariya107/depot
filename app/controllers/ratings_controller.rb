# app/controllers/ratings_controller.rb
class RatingsController < ApplicationController
  before_action :set_product

  def create
    @rating = Current.user.ratings.find_or_initialize_by(product: @product)
    @rating.value = rating_params[:value]

    if @rating.save
      flash.now[:notice] = t(".success", title: @product.title)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to store_index_path, notice: t(".success", title: @product.title) }
      end
    else
      respond_to do |format|
        format.turbo_stream { render :create, status: :unprocessable_content }
        format.html { redirect_to store_index_path, alert: @rating.errors.full_messages.to_sentence }
      end
    end
  end

  private

  def set_product
    @product = Product.find(params[:product_id])
  end

  def rating_params
    params.expect(rating: [ :value ])
  end
end