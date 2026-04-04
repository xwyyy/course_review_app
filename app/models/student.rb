class Student < ApplicationRecord
  has_many :reviews
  has_many :enrollments
  has_many :courses, through: :enrollments

  has_secure_password
end