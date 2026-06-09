# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_06_08_220200) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "draw_assignments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "draw_id", null: false
    t.integer "giver_id", null: false
    t.integer "receiver_id", null: false
    t.datetime "updated_at", null: false
    t.index ["draw_id", "giver_id"], name: "index_draw_assignments_on_draw_id_and_giver_id", unique: true
    t.index ["draw_id"], name: "index_draw_assignments_on_draw_id"
    t.index ["giver_id"], name: "index_draw_assignments_on_giver_id"
    t.index ["receiver_id"], name: "index_draw_assignments_on_receiver_id"
  end

  create_table "draw_exclusions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "event_id", null: false
    t.integer "from_participant_id", null: false
    t.integer "to_participant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id", "from_participant_id", "to_participant_id"], name: "index_draw_exclusions_on_event_and_participants", unique: true
    t.index ["event_id"], name: "index_draw_exclusions_on_event_id"
    t.index ["from_participant_id"], name: "index_draw_exclusions_on_from_participant_id"
    t.index ["to_participant_id"], name: "index_draw_exclusions_on_to_participant_id"
  end

  create_table "draws", force: :cascade do |t|
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.integer "event_id", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_draws_on_event_id", unique: true
  end

  create_table "events", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.date "event_on"
    t.string "meeting_url"
    t.boolean "remote", default: false, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_events_on_user_id"
  end

  create_table "participants", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.integer "event_id", null: false
    t.string "invite_token", null: false
    t.string "name", null: false
    t.integer "rsvp_status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["event_id", "email"], name: "index_participants_on_event_id_and_email", unique: true
    t.index ["event_id"], name: "index_participants_on_event_id"
    t.index ["invite_token"], name: "index_participants_on_invite_token", unique: true
    t.index ["user_id"], name: "index_participants_on_user_id"
  end

  create_table "user_identities", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "provider", null: false
    t.string "uid", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["provider", "uid"], name: "index_user_identities_on_provider_and_uid", unique: true
    t.index ["user_id", "provider"], name: "index_user_identities_on_user_id_and_provider", unique: true
    t.index ["user_id"], name: "index_user_identities_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "encrypted_password"
    t.string "name", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "wishlist_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "notes"
    t.decimal "price_max", precision: 10, scale: 2
    t.decimal "price_min", precision: 10, scale: 2
    t.datetime "updated_at", null: false
    t.string "url", null: false
    t.integer "wishlist_id", null: false
    t.index ["wishlist_id"], name: "index_wishlist_items_on_wishlist_id"
  end

  create_table "wishlists", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "participant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["participant_id"], name: "index_wishlists_on_participant_id", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "draw_assignments", "draws"
  add_foreign_key "draw_assignments", "participants", column: "giver_id"
  add_foreign_key "draw_assignments", "participants", column: "receiver_id"
  add_foreign_key "draw_exclusions", "events"
  add_foreign_key "draw_exclusions", "participants", column: "from_participant_id"
  add_foreign_key "draw_exclusions", "participants", column: "to_participant_id"
  add_foreign_key "draws", "events"
  add_foreign_key "events", "users"
  add_foreign_key "participants", "events"
  add_foreign_key "participants", "users"
  add_foreign_key "user_identities", "users"
  add_foreign_key "wishlist_items", "wishlists"
  add_foreign_key "wishlists", "participants"
end
