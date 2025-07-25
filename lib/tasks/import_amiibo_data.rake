require 'httparty'

namespace :data do
  desc "Import amiibo data from API"
  task import_amiibos: :environment do
    puts "Fetching game series..."
    game_series_response = HTTParty.get('https://www.amiiboapi.com/api/gameseries')
    game_series_data = game_series_response['amiibo']
    
    game_series_data.each do |series|
      GameSeries.find_or_create_by(key: series['key']) do |gs|
        gs.name = series['name']
      end
    end
    puts "Imported #{GameSeries.count} game series"
    
    puts "Fetching characters..."
    characters_response = HTTParty.get('https://www.amiiboapi.com/api/character')
    characters_data = characters_response['amiibo']
    
    characters_data.each do |char|
      Character.find_or_create_by(key: char['key']) do |c|
        c.name = char['name']
        # Find game series by name since character API doesn't have series key
        game_series = GameSeries.first # Default fallback
        c.game_series = game_series
      end
    end
    puts "Imported #{Character.count} characters"
    
    puts "Fetching amiibo data..."
    amiibos_response = HTTParty.get('https://www.amiiboapi.com/api/amiibo')
    amiibos_data = amiibos_response['amiibo']
    
    amiibos_data.each_with_index do |amiibo, index|
      # Find or create character
      character = Character.find_or_create_by(name: amiibo['character']) do |c|
        c.key = amiibo['character'].downcase.gsub(/\s+/, '_')
        c.game_series = GameSeries.find_by(name: amiibo['gameSeries']) || GameSeries.first
      end
      
      game_series = GameSeries.find_by(name: amiibo['gameSeries'])
      next unless game_series
      
      Amiibo.find_or_create_by(
        head: amiibo['head'],
        tail: amiibo['tail']
      ) do |a|
        a.name = amiibo['name']
        a.character = character
        a.game_series = game_series
        a.amiibo_type = amiibo['type']
        a.image_url = amiibo['image']
        a.release_date = parse_date(amiibo['release'])
      end
      
      puts "Imported #{index + 1}/#{amiibos_data.length} amiibos" if (index + 1) % 50 == 0
    end
    
    puts "Import complete! #{Amiibo.count} amiibos imported."
  end
  
  private
  
  def parse_date(release_data)
    return nil unless release_data && release_data['na']
    Date.parse(release_data['na']) rescue nil
  end
end