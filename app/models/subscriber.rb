class Subscriber < ApplicationRecord
  validates :email, presence: true, uniqueness: true

  scope :confirmed, -> { where.not(confirmed_at: nil) }
  scope :unconfirmed, -> { where(confirmed_at: nil) }

  # Generates and persists a new confirmation token digest.
  # Returns the *raw* token for inclusion in the confirmation email.
  def generate_confirmation_token!
    token = SecureRandom.urlsafe_base64(32)
    update!(
      confirmed_at: nil,
      confirmation_token_digest: self.class.digest_token(token),
      confirmation_sent_at: Time.current
    )
    token
  end

  def confirm!(token)
    return false if confirmed_at.present?
    return false if confirmation_token_digest.blank?

    if ActiveSupport::SecurityUtils.secure_compare(self.class.digest_token(token), confirmation_token_digest)
      update!(confirmed_at: Time.current)
      true
    else
      false
    end
  end

  def confirmed?
    confirmed_at.present?
  end

  def unsubscribe_token
    signed_id(purpose: :unsubscribe, expires_in: 90.days)
  end

  def self.find_by_unsubscribe_token(token)
    find_signed(token, purpose: :unsubscribe)
  end

  def self.digest_token(token)
    secret = Rails.application.secret_key_base
    OpenSSL::HMAC.hexdigest("SHA256", secret, token)
  end
end
