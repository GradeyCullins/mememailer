class SubscriptionsController < ApplicationController
  def create
    email = params.dig(:subscriber, :email).to_s.strip.downcase

    subscriber = Subscriber.find_or_initialize_by(email: email)

    if subscriber.save
      token = subscriber.generate_confirmation_token!
      SubscriberMailer.with(subscriber: subscriber, token: token).confirm_email.deliver_later
      redirect_to root_path, notice: "Check your email to confirm your subscription."
    else
      @subscriber = subscriber
      render "pages/home", status: :unprocessable_entity
    end
  end
end
