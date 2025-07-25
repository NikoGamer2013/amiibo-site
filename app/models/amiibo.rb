class Amiibo < ApplicationRecord
  belongs_to :character
  belongs_to :game_series
  
  validates :head, :tail, :name, presence: true
  validates :head, :tail, format: { with: /\A[0-9a-f]{8}\z/i }
  
  scope :by_type, ->(type) { where(amiibo_type: type) if type.present? }
  scope :search_by_name, ->(query) { where("name LIKE ?", "%#{query}%") if query.present? }
  scope :recent, -> { order(created_at: :desc) }
end