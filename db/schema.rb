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

ActiveRecord::Schema[8.1].define(version: 2026_04_19_190001) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  # Custom types defined in this database.
  # Note that some types may not work with other database engines. Be careful if changing database.
  create_enum "gender_type", ["male", "female", "other"]
  create_enum "occupation_type", ["student", "service", "business", "other"]
  create_enum "progress_status_type", ["in_progress", "skipped", "completed"]

  create_table "chapters", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "key", null: false
    t.bigint "learning_module_id", null: false
    t.string "name", null: false
    t.integer "order_index", null: false
    t.datetime "updated_at", null: false
    t.index ["learning_module_id"], name: "index_chapters_on_learning_module_id"
    t.index ["order_index"], name: "index_chapters_on_order_index", unique: true
  end

  create_table "learning_modules", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "key", null: false
    t.string "name", null: false
    t.integer "order_index", null: false
    t.datetime "updated_at", null: false
    t.index ["order_index"], name: "index_learning_modules_on_order_index", unique: true
  end

  create_table "questions", force: :cascade do |t|
    t.text "content", null: false
    t.integer "correct_option", null: false
    t.datetime "created_at", null: false
    t.string "option_1"
    t.string "option_2"
    t.string "option_3"
    t.string "option_4"
    t.datetime "updated_at", null: false
  end

  create_table "test_questions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "question_id", null: false
    t.bigint "test_id", null: false
    t.datetime "updated_at", null: false
    t.index ["question_id"], name: "index_test_questions_on_question_id"
    t.index ["test_id"], name: "index_test_questions_on_test_id"
  end

  create_table "tests", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "testable_id", null: false
    t.string "testable_type", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_tests_on_name", unique: true
    t.index ["testable_type", "testable_id"], name: "index_tests_on_testable"
  end

  create_table "user_answers", force: :cascade do |t|
    t.integer "answer", null: false
    t.datetime "created_at", null: false
    t.bigint "test_question_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["test_question_id"], name: "index_user_answers_on_test_question_id"
    t.index ["user_id"], name: "index_user_answers_on_user_id"
  end

  create_table "user_chapter_progress", force: :cascade do |t|
    t.bigint "chapter_id", null: false
    t.datetime "completed_at", precision: nil
    t.datetime "created_at", null: false
    t.integer "obtained_marks"
    t.datetime "started_at", precision: nil
    t.enum "status", default: "in_progress", null: false, enum_type: "progress_status_type"
    t.integer "total_marks"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["chapter_id"], name: "index_user_chapter_progress_on_chapter_id"
    t.index ["user_id"], name: "index_user_chapter_progress_on_user_id"
  end

  create_table "user_module_progress", force: :cascade do |t|
    t.datetime "completed_at", precision: nil
    t.datetime "created_at", null: false
    t.bigint "learning_module_id", null: false
    t.integer "obtained_marks"
    t.datetime "started_at", precision: nil
    t.enum "status", default: "in_progress", null: false, enum_type: "progress_status_type"
    t.integer "total_marks"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["learning_module_id"], name: "index_user_module_progress_on_learning_module_id"
    t.index ["user_id"], name: "index_user_module_progress_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date_of_birth"
    t.string "email", null: false
    t.string "first_name"
    t.enum "gender", null: false, enum_type: "gender_type"
    t.string "last_name"
    t.enum "occupation", null: false, enum_type: "occupation_type"
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.string "username", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  add_foreign_key "chapters", "learning_modules"
  add_foreign_key "test_questions", "questions"
  add_foreign_key "test_questions", "tests"
  add_foreign_key "user_answers", "test_questions"
  add_foreign_key "user_answers", "users"
  add_foreign_key "user_chapter_progress", "chapters"
  add_foreign_key "user_chapter_progress", "users"
  add_foreign_key "user_module_progress", "learning_modules"
  add_foreign_key "user_module_progress", "users"
end
