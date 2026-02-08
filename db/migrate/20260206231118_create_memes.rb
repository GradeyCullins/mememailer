class CreateMemes < ActiveRecord::Migration[8.1]
  def change
    create_table :memes do |t|
      t.string :title
      t.string :alt_text

      t.timestamps
    end
  end
end
