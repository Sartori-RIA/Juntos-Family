class CreatePlatformAnalyticsTables < ActiveRecord::Migration[8.1]
  def change
    create_table :platform_events do |t|
      t.string :name, null: false
      t.references :user, foreign_key: true
      t.string :country_code, limit: 2
      t.string :locale, limit: 10
      t.json :properties, null: false, default: {}
      t.datetime :occurred_at, null: false

      t.timestamps
    end

    add_index :platform_events, :name
    add_index :platform_events, :occurred_at
    add_index :platform_events, :country_code
    add_index :platform_events, :locale

    create_table :daily_metrics do |t|
      t.date :metric_on, null: false
      t.string :metric_key, null: false
      t.decimal :value, precision: 15, scale: 2, null: false, default: 0

      t.timestamps
    end

    add_index :daily_metrics, %i[metric_on metric_key], unique: true

    change_table :users, bulk: true do |t|
      t.string :country_code, limit: 2
      t.string :preferred_locale, limit: 10
    end
  end
end
