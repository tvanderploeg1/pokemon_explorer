class Type < ApplicationRecord
  has_many :pokemon_types, dependent: :destroy
  has_many :pokemons, through: :pokemon_types

  validates :name, presence: true, uniqueness: true
  validates :name, length: { minimum: 3, maximum: 30 }
end
