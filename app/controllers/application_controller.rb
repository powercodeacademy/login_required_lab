class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception

  def current_user
    session[:name]
  end

  private

  def require_login
    unless current_user
      redirect_to controller: 'sessions', action: 'new'
    end
  end
end
