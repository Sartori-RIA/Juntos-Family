class AddAdminAndLastSeenToUsers < ActiveRecord::Migration[8.0]
  def change
    change_table :users, bulk: true do |t|
      t.boolean :admin, default: false, null: false
      t.datetime :last_seen_at
    end
  end
end
