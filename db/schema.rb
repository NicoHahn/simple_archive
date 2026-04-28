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

ActiveRecord::Schema[8.1].define(version: 2026_04_28_190500) do
  create_table "categories", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "parent_id"
    t.datetime "updated_at", null: false
    t.index ["parent_id"], name: "index_categories_on_parent_id"
  end

  create_table "category_contents", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "category_id", null: false
    t.integer "cooking_time_hours"
    t.integer "cooking_time_minutes"
    t.datetime "created_at", null: false
    t.integer "preparation_time"
    t.integer "servings"
    t.string "type"
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_category_contents_on_category_id"
  end

  create_table "descriptions", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.bigint "describable_id", null: false
    t.string "describable_type", null: false
    t.string "locale", null: false
    t.datetime "updated_at", null: false
    t.index ["describable_type", "describable_id", "locale"], name: "index_descriptions_on_describable_and_locale", unique: true
    t.index ["describable_type", "describable_id"], name: "index_descriptions_on_describable"
    t.index ["describable_type", "describable_id"], name: "index_descriptions_on_describable_type_and_describable_id"
    t.index ["locale"], name: "index_descriptions_on_locale"
  end

  create_table "users", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.date "birthday"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "firstname"
    t.integer "gender"
    t.string "lastname"
    t.string "password_digest"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "categories", "categories", column: "parent_id"
  add_foreign_key "category_contents", "categories"
end
