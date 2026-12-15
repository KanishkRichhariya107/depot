module Localization
  extend ActiveSupport::Concern

  included do
    around_action :switch_locale
  end

  def default_url_options
    { locale: I18n.locale }
  end

  private

  def switch_locale(&action)
    I18n.with_locale(chosen_locale, &action)
  end

  def chosen_locale
    user_locale || locale_from_params || I18n.default_locale
  end

  def user_locale
    resume_session&.user&.locale
  end

  def locale_from_params
    params[:locale].presence_in(I18n.available_locales.map(&:to_s))
  end
end
