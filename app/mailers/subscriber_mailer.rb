class SubscriberMailer < ApplicationMailer
  def confirm_email
    @subscriber = params[:subscriber]
    @token = params[:token]

    mail to: @subscriber.email, subject: "Confirm your MemeMailer subscription"
  end
end
