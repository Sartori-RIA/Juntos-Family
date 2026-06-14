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

ActiveRecord::Schema[8.1].define(version: 2026_06_13_100000) do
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

  create_table "ahoy_events", force: :cascade do |t|
    t.string "name"
    t.text "properties"
    t.datetime "time"
    t.integer "user_id"
    t.integer "visit_id"
    t.index ["name", "time"], name: "index_ahoy_events_on_name_and_time"
    t.index ["user_id"], name: "index_ahoy_events_on_user_id"
    t.index ["visit_id"], name: "index_ahoy_events_on_visit_id"
  end

  create_table "ahoy_visits", force: :cascade do |t|
    t.string "app_version"
    t.string "browser"
    t.string "city"
    t.string "country"
    t.string "device_type"
    t.string "ip"
    t.text "landing_page"
    t.float "latitude"
    t.float "longitude"
    t.string "os"
    t.string "os_version"
    t.string "platform"
    t.text "referrer"
    t.string "referring_domain"
    t.string "region"
    t.datetime "started_at"
    t.text "user_agent"
    t.integer "user_id"
    t.string "utm_campaign"
    t.string "utm_content"
    t.string "utm_medium"
    t.string "utm_source"
    t.string "utm_term"
    t.string "visit_token"
    t.string "visitor_token"
    t.index ["user_id"], name: "index_ahoy_visits_on_user_id"
    t.index ["visit_token"], name: "index_ahoy_visits_on_visit_token", unique: true
    t.index ["visitor_token", "started_at"], name: "index_ahoy_visits_on_visitor_token_and_started_at"
  end

  create_table "billing_promotion_codes", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.integer "amount_off_cents"
    t.string "applies_to", default: "both", null: false
    t.string "code", null: false
    t.string "coupon_type", null: false
    t.datetime "created_at", null: false
    t.bigint "created_by_admin_id", null: false
    t.integer "max_redemptions"
    t.text "note"
    t.integer "percent_off"
    t.datetime "redeem_by"
    t.string "stripe_coupon_id", null: false
    t.string "stripe_promotion_code_id", null: false
    t.integer "times_redeemed", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_billing_promotion_codes_on_code", unique: true
    t.index ["created_by_admin_id"], name: "index_billing_promotion_codes_on_created_by_admin_id"
    t.index ["stripe_promotion_code_id"], name: "index_billing_promotion_codes_on_stripe_promotion_code_id", unique: true
  end

  create_table "daily_metrics", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "metric_key", null: false
    t.date "metric_on", null: false
    t.datetime "updated_at", null: false
    t.decimal "value", precision: 15, scale: 2, default: "0.0", null: false
    t.index ["metric_on", "metric_key"], name: "index_daily_metrics_on_metric_on_and_metric_key", unique: true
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

  create_table "event_creation_credits", force: :cascade do |t|
    t.datetime "consumed_at"
    t.datetime "created_at", null: false
    t.string "stripe_checkout_session_id"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id", "consumed_at"], name: "index_event_creation_credits_on_user_id_and_consumed_at"
    t.index ["user_id"], name: "index_event_creation_credits_on_user_id"
  end

  create_table "events", force: :cascade do |t|
    t.boolean "create_google_meet", default: false, null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.date "event_on"
    t.decimal "gift_budget_max", precision: 10, scale: 2
    t.string "google_calendar_event_id"
    t.boolean "meet_auto_created", default: false, null: false
    t.string "meeting_url"
    t.boolean "remote", default: false, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_events_on_user_id"
  end

  create_table "google_calendar_credentials", force: :cascade do |t|
    t.text "access_token", null: false
    t.datetime "created_at", null: false
    t.datetime "expires_at"
    t.text "refresh_token"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_google_calendar_credentials_on_user_id", unique: true
  end

  create_table "participants", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.integer "event_id", null: false
    t.string "invite_token", null: false
    t.string "name", null: false
    t.datetime "post_draw_declined_at"
    t.integer "rsvp_status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["event_id", "email"], name: "index_participants_on_event_id_and_email", unique: true
    t.index ["event_id"], name: "index_participants_on_event_id"
    t.index ["invite_token"], name: "index_participants_on_invite_token", unique: true
    t.index ["post_draw_declined_at"], name: "index_participants_on_post_draw_declined_at"
    t.index ["user_id"], name: "index_participants_on_user_id"
  end

  create_table "platform_events", force: :cascade do |t|
    t.string "country_code", limit: 2
    t.datetime "created_at", null: false
    t.string "locale", limit: 10
    t.string "name", null: false
    t.datetime "occurred_at", null: false
    t.json "properties", default: {}, null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["country_code"], name: "index_platform_events_on_country_code"
    t.index ["locale"], name: "index_platform_events_on_locale"
    t.index ["name"], name: "index_platform_events_on_name"
    t.index ["occurred_at"], name: "index_platform_events_on_occurred_at"
    t.index ["user_id"], name: "index_platform_events_on_user_id"
  end

  create_table "stripe_webhook_events", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "event_type", null: false
    t.jsonb "payload", default: {}, null: false
    t.datetime "processed_at"
    t.string "status", default: "pending", null: false
    t.string "stripe_event_id", null: false
    t.datetime "updated_at", null: false
    t.index ["stripe_event_id"], name: "index_stripe_webhook_events_on_stripe_event_id", unique: true
  end

  create_table "user_identities", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "provider", null: false
    t.string "uid", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["provider", "uid"], name: "index_user_identities_on_provider_and_uid", unique: true
    t.index ["user_id", "provider"], name: "index_user_identities_on_user_id_and_provider", unique: true
    t.index ["user_id"], name: "index_user_identities_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false, null: false
    t.datetime "billing_subscription_current_period_end"
    t.string "billing_subscription_status", default: "none", null: false
    t.string "billing_subscription_stripe_id"
    t.string "country_code", limit: 2
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "encrypted_password"
    t.integer "events_created_count", default: 0, null: false
    t.datetime "last_seen_at"
    t.string "name", null: false
    t.string "preferred_locale", limit: 10
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.string "stripe_customer_id"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["stripe_customer_id"], name: "index_users_on_stripe_customer_id", unique: true, where: "(stripe_customer_id IS NOT NULL)"
  end

  create_table "wishlist_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "description"
    t.text "notes"
    t.decimal "price_max", precision: 10, scale: 2
    t.decimal "price_min", precision: 10, scale: 2
    t.datetime "updated_at", null: false
    t.string "url"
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
  add_foreign_key "billing_promotion_codes", "users", column: "created_by_admin_id"
  add_foreign_key "draw_assignments", "draws"
  add_foreign_key "draw_assignments", "participants", column: "giver_id"
  add_foreign_key "draw_assignments", "participants", column: "receiver_id"
  add_foreign_key "draw_exclusions", "events"
  add_foreign_key "draw_exclusions", "participants", column: "from_participant_id"
  add_foreign_key "draw_exclusions", "participants", column: "to_participant_id"
  add_foreign_key "draws", "events"
  add_foreign_key "event_creation_credits", "users"
  add_foreign_key "events", "users"
  add_foreign_key "google_calendar_credentials", "users"
  add_foreign_key "participants", "events"
  add_foreign_key "participants", "users"
  add_foreign_key "platform_events", "users"
  add_foreign_key "user_identities", "users"
  add_foreign_key "wishlist_items", "wishlists"
  add_foreign_key "wishlists", "participants"
end
