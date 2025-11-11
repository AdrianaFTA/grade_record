class Grade < ApplicationRecord
  belongs_to :user  # the student this grade belongs to

  validates :course, presence: true
  validates :score, presence: true, numericality: { only_integer: true, in: 0..100 }
end