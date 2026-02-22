class RenameAdminIdToUserIdInReservations < ActiveRecord::Migration[7.2]
  def change
    rename_column :reservations, :admin_id, :user_id
  end
end
