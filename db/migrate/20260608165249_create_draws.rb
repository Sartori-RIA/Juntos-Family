class CreateDraws < ActiveRecord::Migration[8.1]
  def change
    create_table :draws do |t|
      t.references :event, null: false, foreign_key: true, index: { unique: true }
      t.datetime :completed_at

      t.timestamps
    end
  end
end
