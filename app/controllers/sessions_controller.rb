require 'pry'
class SessionsController < ApplicationController
  def new
  end

  def create
    return redirect_to new_session_path unless params[:name] && !params[:name].empty?

    session[:name] = params[:name]
  end

  def destroy
    session.delete(:name)
    redirect_to new_session_path
  end
end
