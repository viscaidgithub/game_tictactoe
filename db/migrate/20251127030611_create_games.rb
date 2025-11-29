class CreateGames < ActiveRecord::Migration[8.0]
  def change
    create_table :games do |t|
      t.text :board, default: '["","","","","","","","",""]'
      t.string :current_player, default: "X"
      t.string :status, default: "playing"   # "playing", "draw", "won"
      t.string :winner

      t.timestamps
    end
  end
end
