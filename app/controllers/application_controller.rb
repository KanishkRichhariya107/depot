class ApplicationController < ActionController::Base
  include Authentication
  include PageHitCounter
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  around_action :switch_locale 
  before_action :update_page_count, if: -> { request.get? && request.format.html? }
  around_action :measure_execution_time

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
  include ActiveStorage::SetCurrent

  def default_url_options
    { locale: I18n.locale }
  end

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

  def measure_execution_time
    start_time = Time.now()
    end_time = Time.now()
    yield
    end_time = Time.now()
  ensure
    duration = end_time - start_time
    response.header["x-responded-in"] = duration.round(2).to_s
  end

  def switch_locale(&action)
    I18n.with_locale(chosen_locale, &action)
  end

  def chosen_locale
    user_locale || locale_from_params || I18n.default_locale
  end

  def user_locale
    user = resume_session&.user
    User.languages[user.language] if user
  end

  def locale_from_params
    params[:locale].presence_in(I18n.available_locales.map(&:to_s))
  end
end
