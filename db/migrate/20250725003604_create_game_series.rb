class CreateGameSeries < ActiveRecord::Migration[8.0]
  def change
    create_table :game_series do |t|
      t.string :key
      t.string :name

      t.timestamps
    end
  end
end
