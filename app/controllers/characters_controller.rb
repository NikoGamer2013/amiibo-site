class CharactersController < ApplicationController
  def index
    @characters = Character.with_amiibos.includes(:game_series, :amiibos)
  end
  
  def show
    @character = Character.find(params[:id])
    @amiibos = @character.amiibos.includes(:game_series)
  end
end