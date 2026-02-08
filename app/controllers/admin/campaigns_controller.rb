module Admin
  class CampaignsController < BaseController
    def index
      @campaigns = Campaign.order(created_at: :desc)
    end

    def new
      @campaign = Campaign.new
    end

    def create
      @campaign = Campaign.new(campaign_params)

      if @campaign.save
        redirect_to admin_campaign_path(@campaign), notice: "Campaign created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def show
      @campaign = Campaign.find(params[:id])
      @memes = Meme.order(created_at: :desc)
    end

    def send_now
      campaign = Campaign.find(params[:id])
      result = CampaignSender.new(campaign: campaign).call

      if result.ok?
        redirect_to admin_campaign_path(campaign), notice: "Sent to #{result.sent_count} subscribers."
      else
        redirect_to admin_campaign_path(campaign), alert: result.error
      end
    end

    private

    def campaign_params
      params.require(:campaign).permit(:subject, :body)
    end
  end
end
