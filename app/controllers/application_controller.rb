class ApplicationController < ActionController::Base
    before_action :authenticate_user!
    helper_method :current_user, :logged_in?

    def current_user
        return unless session[:user_id]
        @current_user ||= User.find(session[:user_id])
    end

    def logged_in?
        current_user != nil
    end

    private

    def authenticate_user! # bang operator for best practice in case we add secure authentication/authorization in the future 
        render json: { error: "You must be logged in to access this page" }, status: :unauthorized unless logged_in?
    end
end
