class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception
  before_action :authenticate_user!

  before_action :configure_permitted_parameters, if: :devise_controller?

    def configure_permitted_parameters
      # For additional fields in app/views/devise/registrations/new.html.erb
      devise_parameter_sanitizer.permit(:sign_up, keys: [:avatar, :first_name, :last_name])

      # For additional in app/views/devise/registrations/edit.html.erb
      update_attrs = [:first_name, :last_name, :password, :password_confirmation, :current_password, :avatar]
      devise_parameter_sanitizer.permit :account_update, keys: update_attrs
    end
end
