class Character < ApplicationRecord
  belongs_to :game_series
  has_many :amiibos, dependent: :destroy
  
  validates :key, presence: true, uniqueness: true
  validates :name, presence: true
  
  scope :with_amiibos, -> { joins(:amiibos).distinct }
end