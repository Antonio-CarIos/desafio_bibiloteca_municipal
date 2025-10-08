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

ActiveRecord::Schema[8.0].define(version: 2025_10_08_013651) do
  create_table "books", force: :cascade do |t|
    t.string "author"
    t.string "title"
    t.string "status"
    t.text "observations"
    t.integer "category_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_books_on_category_id"
  end

  create_table "categories", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "librarians", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "must_change_password"
    t.index ["email"], name: "index_librarians_on_email", unique: true
    t.index ["reset_password_token"], name: "index_librarians_on_reset_password_token", unique: true
  end

  create_table "library_users", force: :cascade do |t|
    t.string "full_name"
    t.string "cpf"
    t.string "phone"
    t.string "email"
    t.string "loan_password"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "loans", force: :cascade do |t|
    t.integer "book_id", null: false
    t.integer "library_user_id", null: false
    t.integer "librarian_id", null: false
    t.date "loan_date"
    t.date "return_date"
    t.date "returned_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["book_id"], name: "index_loans_on_book_id"
    t.index ["librarian_id"], name: "index_loans_on_librarian_id"
    t.index ["library_user_id"], name: "index_loans_on_library_user_id"
  end

  add_foreign_key "books", "categories"
  add_foreign_key "loans", "books"
  add_foreign_key "loans", "librarians"
  add_foreign_key "loans", "library_users"
end
