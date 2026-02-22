class AddRoomIdToReservations < ActiveRecord::Migration[7.2]
  def change
    add_column :reservations, :room_id, :integer
    add_column :reservations, :admin_id, :integer
    add_column :reservations, :total_price, :integer
  end
end
