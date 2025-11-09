class Grade < ApplicationRecord
  belongs_to :user
  belongs_to :course

  validates :score, presence: true, numericality: { greater_than_or_equal_to: 0 }
end