class Ability < ApplicationRecord
  has_many :pokemon_abilities, dependent: :destroy
  has_many :pokemons, through: :pokemon_abilities

  validates :name, presence: true, uniqueness: true
  validates :name, length: { minimum: 3, maximum: 50 }
end
