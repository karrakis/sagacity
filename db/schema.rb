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

ActiveRecord::Schema[8.1].define(version: 2026_07_08_201719) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "chapters", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.integer "position", default: 0, null: false
    t.integer "status", default: 0, null: false
    t.bigint "story_id", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["story_id", "position"], name: "index_chapters_on_story_id_and_position"
    t.index ["story_id"], name: "index_chapters_on_story_id"
  end

  create_table "follows", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "followed_id", null: false
    t.bigint "follower_id", null: false
    t.datetime "updated_at", null: false
    t.index ["followed_id"], name: "index_follows_on_followed_id"
    t.index ["follower_id", "followed_id"], name: "index_follows_on_follower_id_and_followed_id", unique: true
    t.index ["follower_id"], name: "index_follows_on_follower_id"
  end

  create_table "identities", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "provider", null: false
    t.string "uid", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["provider", "uid"], name: "index_identities_on_provider_and_uid", unique: true
    t.index ["user_id"], name: "index_identities_on_user_id"
  end

  create_table "inline_comments", force: :cascade do |t|
    t.string "anchor"
    t.text "body"
    t.bigint "chapter_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["chapter_id"], name: "index_inline_comments_on_chapter_id"
    t.index ["user_id"], name: "index_inline_comments_on_user_id"
  end

  create_table "ratings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "story_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.integer "value", null: false
    t.index ["story_id"], name: "index_ratings_on_story_id"
    t.index ["user_id", "story_id"], name: "index_ratings_on_user_id_and_story_id", unique: true
    t.index ["user_id"], name: "index_ratings_on_user_id"
  end

  create_table "saved_stories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "story_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["story_id"], name: "index_saved_stories_on_story_id"
    t.index ["user_id", "story_id"], name: "index_saved_stories_on_user_id_and_story_id", unique: true
    t.index ["user_id"], name: "index_saved_stories_on_user_id"
  end

  create_table "stories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "status", default: 0, null: false
    t.text "synopsis"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id", "status"], name: "index_stories_on_user_id_and_status"
    t.index ["user_id"], name: "index_stories_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password"
    t.string "name"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "chapters", "stories"
  add_foreign_key "follows", "users", column: "followed_id"
  add_foreign_key "follows", "users", column: "follower_id"
  add_foreign_key "identities", "users"
  add_foreign_key "inline_comments", "chapters"
  add_foreign_key "inline_comments", "users"
  add_foreign_key "ratings", "stories"
  add_foreign_key "ratings", "users"
  add_foreign_key "saved_stories", "stories"
  add_foreign_key "saved_stories", "users"
  add_foreign_key "stories", "users"
end
