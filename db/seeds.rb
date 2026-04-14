require "json"
require "net/http"
require "faker"

PokemonAbility.destroy_all
PokemonType.destroy_all
Ability.destroy_all
Type.destroy_all
Pokemon.destroy_all

BASE_URL = "https://pokeapi.co/api/v2".freeze
POKEMON_LIMIT = 1028
FAKER_TRAINER_COUNT = 100

def fetch_json(url)
  uri = URI(url)
  response = Net::HTTP.get_response(uri)

  unless response.is_a?(Net::HTTPSuccess)
    raise "PokeAPI request failed: #{url} (status #{response.code})"
  end

  JSON.parse(response.body)
end

puts "Seeding Pokemon data from PokeAPI..."

list_data = fetch_json("#{BASE_URL}/pokemon?limit=#{POKEMON_LIMIT}")
pokemon_entries = list_data.fetch("results", [])

pokemon_entries.each_with_index do |entry, index|
  details = fetch_json(entry.fetch("url"))

  pokemon = Pokemon.find_or_initialize_by(pokedex_number: details.fetch("id"))
  pokemon.name = details.fetch("name")
  pokemon.height = details.fetch("height")
  pokemon.weight = details.fetch("weight")
  pokemon.base_experience = details.fetch("base_experience")
  pokemon.sprite_url = details.dig("sprites", "front_default")
  pokemon.save!

  details.fetch("types", []).each do |type_info|
    type_name = type_info.dig("type", "name")
    next if type_name.blank?

    type = Type.find_or_create_by!(name: type_name)
    PokemonType.find_or_create_by!(pokemon: pokemon, type: type)
  end

  details.fetch("abilities", []).each do |ability_info|
    ability_name = ability_info.dig("ability", "name")
    next if ability_name.blank?

    ability = Ability.find_or_create_by!(name: ability_name)
    PokemonAbility.find_or_create_by!(pokemon: pokemon, ability: ability)
  end

  puts "[#{index + 1}/#{pokemon_entries.length}] seeded #{pokemon.name}"
end

puts "\nSeeding trainers with Faker..."
Trainer.delete_all
FAKER_TRAINER_COUNT.times do
  Trainer.create!(
    name: Faker::Name.unique.name,
    hometown: Faker::Address.city,
    badge_count: rand(0..8)
  )
end

puts "\nSeed complete."
puts "Pokemon: #{Pokemon.count}"
puts "Types: #{Type.count}"
puts "Abilities: #{Ability.count}"
puts "PokemonType joins: #{PokemonType.count}"
puts "PokemonAbility joins: #{PokemonAbility.count}"
puts "Trainers (Faker): #{Trainer.count}"

total_rows = Pokemon.count + Type.count + Ability.count + PokemonType.count + PokemonAbility.count + Trainer.count
puts "Total rows (all tables above): #{total_rows}"
