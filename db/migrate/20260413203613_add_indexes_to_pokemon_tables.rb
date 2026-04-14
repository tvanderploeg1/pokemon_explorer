class AddIndexesToPokemonTables < ActiveRecord::Migration[8.1]
  def change
    add_index :pokemons, :name, unique: true
    add_index :pokemons, :pokedex_number, unique: true
    add_index :types, :name, unique: true
    add_index :abilities, :name, unique: true
    add_index :pokemon_types, [:pokemon_id, :type_id], unique: true
    add_index :pokemon_abilities, [:pokemon_id, :ability_id], unique: true
  end
end
