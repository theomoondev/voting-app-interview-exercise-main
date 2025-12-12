class UsersController < ApplicationController
  skip_before_action :authenticate_user!, only: [:login]

  def login
    @user = User.new(
      email: user_params[:email].downcase,
      zip_code: user_params[:zip_code]
    )
    existing_user = User.find_by(email: @user.email.downcase) # email is unique per user

    if existing_user # login
      # in a real app, we would probably verify/update zip code here too
      session[:user_id] = existing_user.id
      render json: { message: "Logged in as #{existing_user.email}", redirect_link: root_path }, status: :ok # TODO: redirect to voting page
    elsif @user.save # signup and login
      session[:user_id] = @user.id
      render json: { message: "User created and logged in as #{@user.email}", redirect_link: root_path }, status: :created # TODO: redirect to voting page
    else
      render json: { error: "Error logging in: " + @user.errors.full_messages.to_sentence, redirect_link: logout_user_path }, status: :bad_request
      return
    end
  end

  # logging out does not appear to be in scope for this exercise, but adding this for testing purposes
  def logout
    session[:user_id] = nil
    redirect_to root_path
  end

  private

  def user_params
    params.require(:user).permit(:email, :zip_code)
  end
end
