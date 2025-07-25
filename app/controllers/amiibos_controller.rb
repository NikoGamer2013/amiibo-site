class AmiibosController < ApplicationController
  def index
    @amiibos = Amiibo.includes(:character, :game_series)
    @amiibos = @amiibos.search_by_name(params[:search]) if params[:search].present?
    @amiibos = @amiibos.by_type(params[:type]) if params[:type].present?
    @amiibos = @amiibos.limit(100)
    
    @types = Amiibo.distinct.pluck(:amiibo_type).compact.sort
  end
  
  def show
    @amiibo = Amiibo.includes(:character, :game_series).find(params[:id])
  end
  
  def search
    redirect_to amiibos_path(search: params[:query])
  end
end