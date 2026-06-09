# frozen_string_literal: true

class AddGoogleCalendarAndMeetFields < ActiveRecord::Migration[8.1]
  def change
    create_table :google_calendar_credentials do |t|
      t.references :user, null: false, foreign_key: true, index: { unique: true }
      t.text :access_token, null: false
      t.text :refresh_token
      t.datetime :expires_at
      t.timestamps
    end

    change_table :events, bulk: true do |t|
      t.boolean :create_google_meet, null: false, default: false
      t.boolean :meet_auto_created, null: false, default: false
      t.string :google_calendar_event_id
    end
  end
end
