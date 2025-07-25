class GameSeries < ApplicationRecord
  has_many :characters, dependent: :destroy
  has_many :amiibos, dependent: :destroy
  
  validates :key, presence: true, uniqueness: true
  validates :name, presence: true
  
  scope :with_amiibos, -> { joins(:amiibos).distinct }
end