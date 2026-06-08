class CreateDrawExclusions < ActiveRecord::Migration[8.1]
  def change
    create_table :draw_exclusions do |t|
      t.references :event, null: false, foreign_key: true
      t.references :from_participant, null: false, foreign_key: { to_table: :participants }
      t.references :to_participant, null: false, foreign_key: { to_table: :participants }

      t.timestamps
    end

    add_index :draw_exclusions,
              [ :event_id, :from_participant_id, :to_participant_id ],
              unique: true,
              name: "index_draw_exclusions_on_event_and_participants"
  end
end
