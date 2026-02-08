module Admin
  class DashboardController < BaseController
    def show
      @subscriber_count = Subscriber.count
      @confirmed_subscriber_count = Subscriber.confirmed.count
      @meme_count = Meme.count
      @campaign_count = Campaign.count
    end
  end
end
