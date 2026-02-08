class Meme < ApplicationRecord
  has_one_attached :image

  validates :title, presence: true
  validate :image_must_be_attached

  def display_alt
    alt_text.presence || title
  end

  private

  def image_must_be_attached
    errors.add(:image, "must be attached") unless image.attached?
  end
end
