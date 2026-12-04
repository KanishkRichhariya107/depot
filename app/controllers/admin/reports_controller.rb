class Admin::ReportsController < ApplicationController
  before_action :require_admin
  def index
    @from = parse_date(params[:from]) || 4.days.ago.to_date
    @to = parse_date(params[:to]) || Date.current
    @orders = Order.where(created_at: @from.beginning_of_day..@to.end_of_day).includes(line_items: :product).order(created_at: :desc)
  end

  private

  def parse_date(date)
    date.presence&.to_date
  rescue Date::Error
    falsh.now[:alert] = 'Invalid date'
    nil
  end
end