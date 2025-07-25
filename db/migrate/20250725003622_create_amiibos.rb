class CreateAmiibos < ActiveRecord::Migration[8.0]
  def change
    create_table :amiibos do |t|
      t.string :head
      t.string :tail
      t.string :name
      t.references :character, null: false, foreign_key: true
      t.references :game_series, null: false, foreign_key: true
      t.string :amiibo_type
      t.string :image_url
      t.date :release_date

      t.timestamps
    end
  end
end
