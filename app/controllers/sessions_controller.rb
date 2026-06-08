class SessionsController < ApplicationController
  before_action :redirect_if_logged_in, only: %i[ new create ]

  def new
    @user = User.new
  end

  def create
    user = User.find_by(email: params[:email].to_s.strip.downcase)

    if user&.authenticate(params[:password])
      start_session(user)
      redirect_to root_path, notice: t(".signed_in")
    else
      flash.now[:alert] = t(".invalid_credentials")
      @user = User.new(email: params[:email])
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    end_session
    redirect_to root_path, notice: t(".signed_out")
  end

  private

  def redirect_if_logged_in
    redirect_to root_path if logged_in?
  end
end
