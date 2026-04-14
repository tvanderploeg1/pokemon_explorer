class AbilitiesController < ApplicationController
  before_action :set_ability, only: [:show]

  def index
    @abilities = Ability.order(:name).page(params[:page]).per(RECORDS_PER_PAGE)
  end

  def show
    @pokemons = @ability.pokemons.order(:pokedex_number).page(params[:page]).per(RECORDS_PER_PAGE)
  end

  private

  def set_ability
    @ability = Ability.find(params[:id])
  end
end
