class CreateSubscribers < ActiveRecord::Migration[8.1]
  def change
    create_table :subscribers do |t|
      t.string :email
      t.datetime :confirmed_at
      t.string :confirmation_token_digest
      t.datetime :confirmation_sent_at

      t.timestamps
    end
  end
end
