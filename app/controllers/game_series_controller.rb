class GameSeriesController < ApplicationController
  def index
    @game_series = GameSeries.with_amiibos.includes(:amiibos)
  end
  
  def show
    @game_series = GameSeries.find(params[:id])
    @amiibos = @game_series.amiibos.includes(:character)
  end
end