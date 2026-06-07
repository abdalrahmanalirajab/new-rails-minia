# app/models/post.rb
class Post < ApplicationRecord
  belongs_to :creator, class_name: "User", foreign_key: "user_id"
end
