module Admin
  class CampaignMemesController < BaseController
    def create
      campaign = Campaign.find(params[:campaign_id])
      meme = Meme.find(params[:campaign_meme][:meme_id])

      campaign.campaign_memes.create!(
        meme: meme,
        position: campaign.campaign_memes.maximum(:position).to_i + 1
      )

      redirect_to admin_campaign_path(campaign), notice: "Added meme."
    end

    def destroy
      campaign = Campaign.find(params[:campaign_id])
      campaign_meme = campaign.campaign_memes.find(params[:id])
      campaign_meme.destroy!
      redirect_to admin_campaign_path(campaign), notice: "Removed meme."
    end
  end
end
