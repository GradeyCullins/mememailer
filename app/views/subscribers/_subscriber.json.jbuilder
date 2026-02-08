json.extract! subscriber, :id, :email, :confirmed_at, :confirmation_token_digest, :confirmation_sent_at, :created_at, :updated_at
json.url subscriber_url(subscriber, format: :json)
