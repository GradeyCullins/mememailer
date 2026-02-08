class CreateCampaignMemes < ActiveRecord::Migration[8.1]
  def change
    create_table :campaign_memes do |t|
      t.references :campaign, null: false, foreign_key: true
      t.references :meme, null: false, foreign_key: true
      t.integer :position

      t.timestamps
    end
  end
end
