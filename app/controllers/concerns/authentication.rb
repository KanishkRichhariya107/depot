module Authentication
  extend ActiveSupport::Concern
  INACTIVITY_TIMEOUT = 10.minutes
  TOUCH_EVERY = 1.minute

  included do
    before_action :require_authentication
    helper_method :authenticated?

    def require_admin
      unless Current.user && Current.user.admin?
        redirect_to store_index_path, notice: " Only Admin can access that page "
      end
    end
  end

  class_methods do
    def allow_unauthenticated_access(**options)
      skip_before_action :require_authentication, **options
    end
  end

  private
    def authenticated?
      resume_session
    end

    def require_authentication
      resume_session || request_authentication
    end

    def resume_session
      Current.session ||= find_active_session
    end

    def find_session_by_cookie
      Session.find_by(id: cookies.signed[:session_id]) if cookies.signed[:session_id]
    end

    def request_authentication
      session[:return_to_after_authenticating] = request.url
      redirect_to new_session_path
    end

    def after_authentication_url
      return_url = session.delete(:return_to_after_authenticating)
      Current.user.admin? ? admin_reports_url : (return_url || admin_url)
    end

    def start_new_session_for(user)
      user.sessions.create!(user_agent: request.user_agent, ip_address: request.remote_ip).tap do |session|
        Current.session = session
        cookies.signed.permanent[:session_id] = { value: session.id, httponly: true, same_site: :lax }
      end
    end

    def terminate_session
      Current.session.destroy
      cookies.delete(:session_id)
    end

    def find_active_session
      session_record = find_session_by_cookie
      return unless session_record

      if session_record.updated_at < INACTIVITY_TIMEOUT.ago
        session_record.destroy
        cookies.delete(:session_id)
        flash[:alert] = "You were logged out after #{INACTIVITY_TIMEOUT} minutes of inactivity."
        return nil
      end
      session_record.touch if session_record.updated_at < TOUCH_EVERY.ago
      session_record
    end
end
