class CreateDrawAssignments < ActiveRecord::Migration[8.1]
  def change
    create_table :draw_assignments do |t|
      t.references :draw, null: false, foreign_key: true
      t.references :giver, null: false, foreign_key: { to_table: :participants }
      t.references :receiver, null: false, foreign_key: { to_table: :participants }

      t.timestamps
    end

    add_index :draw_assignments, [ :draw_id, :giver_id ], unique: true
  end
end
