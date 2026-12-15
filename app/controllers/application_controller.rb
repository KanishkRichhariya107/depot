class ApplicationController < ActionController::Base
  include Authentication
  include PageHitCounter
  include Localization
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  around_action :measure_execution_time

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
  include ActiveStorage::SetCurrent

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
end
