# app/models/user.rb
class User < ApplicationRecord
  # 1. Validate the presence of all fields
  validates :name, :DOB, :email, :phone_number, presence: true

  # 2. Validate email structure layout using a regular expression (Regex)
  VALID_EMAIL_REGEX = /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i
  validates :email, format: { with: VALID_EMAIL_REGEX, message: "must be a valid email address structure" }

  # 3. Validate email uniqueness at the model level (case-insensitive)
  validates :email, uniqueness: { case_sensitive: false }
end