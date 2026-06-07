# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# db/seeds.rb
# db/seeds.rb

puts "Cleaning up old data..."
# Destroy in order of dependencies to avoid foreign key violations
PostEditor.destroy_all if defined?(PostEditor)
Editor.destroy_all if defined?(Editor)
Post.destroy_all if defined?(Post)
User.destroy_all if defined?(User)

puts "Creating seed records..."

# 1. Create a User that satisfies presence validations, email uniqueness, and NOT NULL address
user1 = User.create!(
  name: "Abdalrahman",
  email: "abdo.ali@example.com",
  DOB: "2000-01-01",
  phone_number: "01234567890",
  address: "Tor Sinai" # This satisfies the database NOT NULL constraint!
)

# 2. Create a Post linked via our custom 'creator' association alias (user_id)
post1 = Post.create!(
  title: "Mastering Rails 8 Associations",
  content: "Today we successfully built a custom 1:M alias and a manual M:M join table connection.",
  creator: user1
)

# 3. Create an Editor record
editor1 = Editor.create!(
  name: "Eng. Ali"
)

# 4. Manually link them together through our explicit Join Table model
PostEditor.create!(
  post: post1,
  editor: editor1
)

puts "=================================================="
puts "🎉 SUCCESS: Seed data built perfectly!"
puts "--> Created User: #{User.first.name} (Address: #{User.first.address})"
puts "--> Created Post: '#{User.first.posts.first.title}' via custom creator alias."
puts "--> Linked Editor: #{Post.first.editors.first.name} to the post."
puts "=================================================="