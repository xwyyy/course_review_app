class Teacher < ApplicationRecord
  has_many :courses
  has_one :teacher_profile
end