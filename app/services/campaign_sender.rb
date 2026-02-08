class CampaignSender
  Result = Struct.new(:ok?, :sent_count, :error, keyword_init: true)

  def initialize(campaign:)
    @campaign = campaign
  end

  def call
    return Result.new(ok?: false, error: "Already sent.") if @campaign.sent?
    return Result.new(ok?: false, error: "Add at least one meme before sending.") if @campaign.memes.empty?

    subscribers = Subscriber.confirmed

    subscribers.find_each do |subscriber|
      CampaignMailer.with(subscriber: subscriber, campaign: @campaign).weekly.deliver_later
    end

    @campaign.update!(sent_at: Time.current)

    Result.new(ok?: true, sent_count: subscribers.count)
  rescue => e
    Result.new(ok?: false, error: e.message)
  end
end
