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

  def after_sign_in_path_for(resource)
    request.referrer
  end

  def after_sign_out_path_for(resource_or_scope)
    request.referrer
  end

  include Pundit

  # Pundit: white-list approach.
  after_action :verify_authorized, except: [:index, :featured, :tagged], unless: :skip_pundit?
  after_action :verify_policy_scoped, only: [:index, :featured, :tagged], unless: :skip_pundit?

  # Uncomment when you *really understand* Pundit!
  # rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized
  # def user_not_authorized
  #   flash[:alert] = "You are not authorized to perform this action."
  #   redirect_to(root_path)
  # end

  private

  def skip_pundit?
    devise_controller? || params[:controller] =~ /(^(rails_)?admin)|(^pages$)/
  end
end
