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

ActiveRecord::Schema[8.1].define(version: 2026_05_07_013515) do
  create_table "conversations", force: :cascade do |t|
    t.string "beneficiary_name"
    t.datetime "created_at", null: false
    t.datetime "ended_at"
    t.string "location_city"
    t.string "location_state"
    t.string "resolution"
    t.bigint "sector_id"
    t.string "session_token", null: false
    t.datetime "started_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "user_satisfied"
    t.index ["resolution"], name: "index_conversations_on_resolution"
    t.index ["sector_id"], name: "index_conversations_on_sector_id"
    t.index ["session_token"], name: "index_conversations_on_session_token", unique: true
    t.index ["started_at"], name: "index_conversations_on_started_at"
  end

  create_table "faq_entries", force: :cascade do |t|
    t.text "answer", null: false
    t.string "category", null: false
    t.datetime "created_at", null: false
    t.integer "helpful_count", default: 0, null: false
    t.integer "position", default: 0, null: false
    t.boolean "published", default: true, null: false
    t.string "question", null: false
    t.datetime "updated_at", null: false
    t.index ["category"], name: "index_faq_entries_on_category"
    t.index ["published"], name: "index_faq_entries_on_published"
  end

  create_table "knowledge_articles", force: :cascade do |t|
    t.string "category", null: false
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.boolean "published", default: true, null: false
    t.string "slug", null: false
    t.text "summary"
    t.string "tags"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "views_count", default: 0, null: false
    t.index ["category"], name: "index_knowledge_articles_on_category"
    t.index ["slug"], name: "index_knowledge_articles_on_slug", unique: true
  end

  create_table "malu_profiles", force: :cascade do |t|
    t.string "assistant_name", default: "Malu", null: false
    t.datetime "created_at", null: false
    t.integer "max_tokens", default: 600, null: false
    t.string "model"
    t.text "system_prompt", null: false
    t.decimal "temperature", precision: 3, scale: 2, default: "0.3", null: false
    t.datetime "updated_at", null: false
  end

  create_table "messages", force: :cascade do |t|
    t.text "content", null: false
    t.bigint "conversation_id", null: false
    t.datetime "created_at", null: false
    t.string "intent"
    t.string "role", null: false
    t.bigint "sector_id"
    t.datetime "updated_at", null: false
    t.index ["conversation_id"], name: "index_messages_on_conversation_id"
    t.index ["sector_id"], name: "index_messages_on_sector_id"
  end

  create_table "sectors", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "business_hours"
    t.string "contact_email"
    t.string "contact_phone"
    t.datetime "created_at", null: false
    t.text "description"
    t.text "keywords"
    t.string "name", null: false
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_sectors_on_name", unique: true
    t.index ["slug"], name: "index_sectors_on_slug", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "current_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "email", null: false
    t.datetime "last_sign_in_at"
    t.string "last_sign_in_ip"
    t.string "name", null: false
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "conversations", "sectors"
  add_foreign_key "messages", "conversations"
  add_foreign_key "messages", "sectors"
end
