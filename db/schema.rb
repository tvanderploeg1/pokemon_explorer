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

ActiveRecord::Schema[8.1].define(version: 2026_04_13_203613) do
  create_table "abilities", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "effect_text"
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_abilities_on_name", unique: true
  end

  create_table "pokemon_abilities", force: :cascade do |t|
    t.integer "ability_id", null: false
    t.datetime "created_at", null: false
    t.integer "pokemon_id", null: false
    t.datetime "updated_at", null: false
    t.index ["ability_id"], name: "index_pokemon_abilities_on_ability_id"
    t.index ["pokemon_id", "ability_id"], name: "index_pokemon_abilities_on_pokemon_id_and_ability_id", unique: true
    t.index ["pokemon_id"], name: "index_pokemon_abilities_on_pokemon_id"
  end

  create_table "pokemon_types", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "pokemon_id", null: false
    t.integer "type_id", null: false
    t.datetime "updated_at", null: false
    t.index ["pokemon_id", "type_id"], name: "index_pokemon_types_on_pokemon_id_and_type_id", unique: true
    t.index ["pokemon_id"], name: "index_pokemon_types_on_pokemon_id"
    t.index ["type_id"], name: "index_pokemon_types_on_type_id"
  end

  create_table "pokemons", force: :cascade do |t|
    t.integer "base_experience"
    t.datetime "created_at", null: false
    t.integer "height"
    t.string "name"
    t.integer "pokedex_number"
    t.string "sprite_url"
    t.datetime "updated_at", null: false
    t.integer "weight"
    t.index ["name"], name: "index_pokemons_on_name", unique: true
    t.index ["pokedex_number"], name: "index_pokemons_on_pokedex_number", unique: true
  end

  create_table "trainers", force: :cascade do |t|
    t.integer "badge_count"
    t.datetime "created_at", null: false
    t.string "hometown"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "types", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_types_on_name", unique: true
  end

  add_foreign_key "pokemon_abilities", "abilities"
  add_foreign_key "pokemon_abilities", "pokemons"
  add_foreign_key "pokemon_types", "pokemons"
  add_foreign_key "pokemon_types", "types"
end
