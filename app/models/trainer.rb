class Trainer < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :badge_count, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
