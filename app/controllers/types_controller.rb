class TypesController < ApplicationController
  before_action :set_type, only: [:show]

  def index
    @types = Type.order(:name).page(params[:page]).per(RECORDS_PER_PAGE)
  end

  def show
    @pokemons = @type.pokemons.order(:pokedex_number).page(params[:page]).per(RECORDS_PER_PAGE)
  end

  private

  def set_type
    @type = Type.find(params[:id])
  end
end
