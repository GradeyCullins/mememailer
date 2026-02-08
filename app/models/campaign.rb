class Campaign < ApplicationRecord
  has_many :campaign_memes, -> { order(:position) }, dependent: :destroy
  has_many :memes, through: :campaign_memes

  validates :subject, presence: true

  def sent?
    sent_at.present?
  end
end
