class AddRemoteMeetingToEvents < ActiveRecord::Migration[8.1]
  def change
    change_table :events, bulk: true do |t|
      t.boolean :remote, null: false, default: false
      t.string :meeting_url
    end
  end
end
