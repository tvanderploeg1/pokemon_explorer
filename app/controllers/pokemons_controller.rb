class PokemonsController < ApplicationController
  before_action :set_pokemon, only: [:show]

  def index
    @types_for_filter = Type.order(:name)
    @search_query = params[:q].to_s.strip
    @selected_type_id = params[:type_id].to_s

    pokemon_scope = Pokemon.includes(:types).order(:pokedex_number)

    if @search_query.present?
      escaped_query = ActiveRecord::Base.sanitize_sql_like(@search_query)
      pokemon_scope = pokemon_scope.where("pokemons.name LIKE ?", "%#{escaped_query}%")
    end

    if @selected_type_id.present?
      pokemon_scope = pokemon_scope.joins(:types).where(types: { id: @selected_type_id }).distinct
    end

    @pokemons = pokemon_scope.page(params[:page]).per(RECORDS_PER_PAGE)
  end

  def show
  end

  private

  def set_pokemon
    @pokemon = Pokemon.includes(:types, :abilities).find(params[:id])
  end
end
