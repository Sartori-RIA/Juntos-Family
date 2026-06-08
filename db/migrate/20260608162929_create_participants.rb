class CreateParticipants < ActiveRecord::Migration[8.1]
  def change
    create_table :participants do |t|
      t.references :event, null: false, foreign_key: true
      t.references :user, null: true, foreign_key: true
      t.string :name, null: false
      t.string :email, null: false
      t.integer :rsvp_status, null: false, default: 0

      t.timestamps
    end

    add_index :participants, [ :event_id, :email ], unique: true
  end
end
