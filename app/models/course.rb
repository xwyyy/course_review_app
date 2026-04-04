class Course < ApplicationRecord
  belongs_to :teacher

  has_many :reviews
  has_many :enrollments
  has_many :students, through: :enrollments
end