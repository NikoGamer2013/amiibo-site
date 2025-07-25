class HomeController < ApplicationController
  def index
    @stats = {
      total_amiibos: Amiibo.count,
      total_characters: Character.count,
      total_game_series: GameSeries.count,
      recent_amiibos: Amiibo.includes(:character, :game_series).recent.limit(6)
    }
  end
end