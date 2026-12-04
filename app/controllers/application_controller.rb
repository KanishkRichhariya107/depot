class ApplicationController < ActionController::Base
  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  @@hit = Hash.new(0)
  allow_browser versions: :modern
  before_action :set_i18n_locale_from_params
  before_action :update_page_count, if: -> { request.get? && request.format.html? }
  around_action :measure_execution_time

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
  include ActiveStorage::SetCurrent

  def set_i18n_locale_from_params
    if params[:locale]
      if I18n.available_locales.map(&:to_s).include?(params[:locale])
        I18n.locale = params[:locale]
      else
        flash.now[:notice] = "#{params[:locale]} translation not available"
        logger.error flash.now[:notice]
      end
    end
  end

  private

  def update_page_count
    @@hit[request.path] += 1
    @page_hits = @@hit[request.path]
  end

  def measure_execution_time
    start_time = Time.now()
    end_time = Time.now() 
    yield
    end_time = Time.now()
  ensure
    duration = end_time - start_time
    response.header["x-responded-in"] = duration.round(2).to_s
  end
end
