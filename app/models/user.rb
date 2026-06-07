# app/models/user.rb
class User < ApplicationRecord
  # Keep your validations from Lab 3A here
  validates :name, :DOB, :email, :phone_number, :address, presence: true
  validates :email, uniqueness: { case_sensitive: false }

  # Add this line for Lab 4A:
  has_many :posts, foreign_key: "user_id", dependent: :destroy
end