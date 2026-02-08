class CreateCampaigns < ActiveRecord::Migration[8.1]
  def change
    create_table :campaigns do |t|
      t.string :subject
      t.text :body
      t.datetime :sent_at

      t.timestamps
    end
  end
end
