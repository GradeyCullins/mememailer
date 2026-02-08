class CampaignMailer < ApplicationMailer
  def weekly
    @subscriber = params[:subscriber]
    @campaign = params[:campaign]
    @memes = @campaign.memes
    @unsubscribe_url = unsubscribe_url(token: @subscriber.unsubscribe_token)

    mail to: @subscriber.email, subject: @campaign.subject
  end
end
