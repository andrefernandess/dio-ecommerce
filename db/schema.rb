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

ActiveRecord::Schema[8.1].define(version: 2025_11_18_183208) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "carros", force: :cascade do |t|
    t.integer "ano"
    t.datetime "created_at", null: false
    t.string "marca", limit: 150
    t.string "modelo", limit: 200
    t.datetime "updated_at", null: false
  end

  create_table "enderecos", force: :cascade do |t|
    t.string "cep", limit: 50
    t.string "cidade", limit: 150
    t.string "complemento", limit: 250
    t.datetime "created_at", null: false
    t.string "estado", limit: 2
    t.string "logradouro", limit: 255
    t.string "numero", limit: 50
    t.datetime "updated_at", null: false
  end

  create_table "fornecedor_tipos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nome", limit: 100
    t.datetime "updated_at", null: false
  end

  create_table "fornecedores", force: :cascade do |t|
    t.string "cep", limit: 11
    t.string "cnpj", limit: 25
    t.datetime "created_at", null: false
    t.string "email", limit: 50
    t.text "endereco"
    t.bigint "fornecedor_tipo_id"
    t.string "nome", limit: 150
    t.string "termos", limit: 5
    t.datetime "updated_at", null: false
    t.index ["fornecedor_tipo_id"], name: "index_fornecedores_on_fornecedor_tipo_id"
  end

  create_table "fornecedores_enderecos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "endereco_id", null: false
    t.bigint "fornecedor_id", null: false
    t.datetime "updated_at", null: false
    t.index ["endereco_id"], name: "index_fornecedores_enderecos_on_endereco_id"
    t.index ["fornecedor_id"], name: "index_fornecedores_enderecos_on_fornecedor_id"
  end

  add_foreign_key "fornecedores", "fornecedor_tipos"
  add_foreign_key "fornecedores_enderecos", "enderecos"
  add_foreign_key "fornecedores_enderecos", "fornecedores"
end
