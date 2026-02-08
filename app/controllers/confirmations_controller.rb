class ConfirmationsController < ApplicationController
  def show
    email = params[:email].to_s.strip.downcase
    token = params[:token].to_s

    subscriber = Subscriber.find_by(email: email)

    if subscriber&.confirm!(token)
      redirect_to root_path, notice: "Confirmed. You’re on the list."
    else
      redirect_to root_path, alert: "That confirmation link is invalid or expired."
    end
  end
end
