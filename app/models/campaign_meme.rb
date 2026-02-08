class CampaignMeme < ApplicationRecord
  belongs_to :campaign
  belongs_to :meme

  validates :position, numericality: { only_integer: true, allow_nil: true }
end
