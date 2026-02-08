class AddIndexesToSubscribers < ActiveRecord::Migration[8.1]
  def change
    add_index :subscribers, :email, unique: true
    add_index :subscribers, :confirmation_token_digest
  end
end
