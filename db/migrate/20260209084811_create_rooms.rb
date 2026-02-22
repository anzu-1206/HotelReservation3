class CreateRooms < ActiveRecord::Migration[7.2]
  def change
    create_table :rooms do |t|
      t.string :name
      t.string :introduction
      t.integer :fee
      t.string :adress

      t.timestamps
    end
  end
end
