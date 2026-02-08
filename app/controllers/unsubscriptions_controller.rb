class UnsubscriptionsController < ApplicationController
  def show
    token = params[:token].to_s
    subscriber = Subscriber.find_by_unsubscribe_token(token)

    if subscriber
      subscriber.destroy!
      redirect_to root_path, notice: "You have been unsubscribed."
    else
      redirect_to root_path, alert: "That unsubscribe link is invalid or expired."
    end
  end
end
