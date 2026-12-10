class Admin::ReportsController < ApplicationController
  before_action :require_admin
  before_action :sanitize_date_params, only: :index

  def index
    @orders = Order.where(created_at: @from.beginning_of_day..@to.end_of_day).includes(line_items: :product).order(created_at: :desc).page(params[:page]).per(10)
  end

  private

  def sanitize_date_params
    @from = params[:from].presence&.to_date || 4.days.ago.to_date
    @to = params[:to].presence&.to_date || Date.current
  end
end
