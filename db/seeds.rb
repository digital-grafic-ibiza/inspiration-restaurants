require 'json'
require 'open-uri'

url_restaurant = 'https://ibizaformentera-api.herokuapp.com/api/v1/ads/restaurant'
restaurants_serialized = open(url_restaurant).read
restaurants = JSON.parse(restaurants_serialized)

url_beach_restaurant = 'https://ibizaformentera-api.herokuapp.com/api/v1/ads/beach_restaurant'
beach_restaurants_serialized = open(url_beach_restaurant).read
beach_restaurants = JSON.parse(beach_restaurants_serialized)

url_cafe = 'https://ibizaformentera-api.herokuapp.com/api/v1/ads/cafe'
cafes_serialized = open(url_cafe).read
cafes = JSON.parse(cafes_serialized)

puts 'Cleaning database...'
puts 'Purging images'
Restaurant.all.each do |r|
  r.images.purge
end
puts 'Destroying restaurants'
Restaurant.destroy_all
puts 'Destroying categories'
Category.destroy_all
puts 'Destroying users'
User.destroy_all
puts 'Creating admin user'
user = User.first_or_initialize(email: "admin@admin.com", password: "admin1", first_name: "Owen", last_name: "Moss", admin: true)
user.avatar.attach(io: File.open("app/assets/images/avatar_owen.jpg"), filename: "avatar_owen.jpg")
user.save

puts 'Creating categories...'
categories = ["Restaurant", "Beach Club", "Cafe"]
categories.each do |category|
  Category.create!(name: category)
end

puts 'Creating restaurants...'

restaurants.each do |restaurant|
  restaurants_without_images = Restaurant.new( user_id: user.id, category_id: Category.first.id )
  restaurants_without_images.name = restaurant["empresa"]
  restaurants_without_images.phone = restaurant["tel"]
  restaurants_without_images.email = restaurant["email_principal"]
  restaurants_without_images.facebook = restaurant['facebook'].gsub(/\s+/, "")
  restaurants_without_images.instagram = restaurant['instagram'].gsub(/\s+/, "")
  restaurants_without_images.twitter = restaurant['twitter'].gsub(/\s+/, "")
  restaurants_without_images.active = restaurant["activo"]
  restaurants_without_images.price = rand(3)
  restaurants_without_images.rating = 4
  restaurants_without_images.description = restaurant["descripcion"]
  restaurants_without_images.website = restaurant["web"].gsub(/\s+/, "")
  restaurants_without_images.city = restaurant["poblacion_principal"]
  restaurants_without_images.island = restaurant["isla"].capitalize
  restaurants_without_images.mobile = restaurant["movil_principal"]
  restaurants_without_images.longitude = restaurant["lon"]
  restaurants_without_images.latitude = restaurant["lat"]
  restaurants_without_images.featured = true
  restaurants_without_images.api_id = restaurant["id"]
  restaurants_without_images.tag_list.add(['Steakhouse', 'Mexican', 'Italian', 'Indian', 'Chinese', 'Thai', 'French', 'Seafood'].sample)
  restaurants_without_images.opening_hours_morning = DateTime.parse('9:00:00+00:00')
  restaurants_without_images.closing_hours_morning = DateTime.parse('14:00:00+00:00')
  restaurants_without_images.opening_hours_afternoon = DateTime.parse('19:00+00:00')
  restaurants_without_images.closing_hours_afternoon = DateTime.parse('00:00+00:00')
  restaurants_without_images.save
end

puts 'Creating beach clubs...'

beach_restaurants.each do |restaurant|
  restaurants_without_images = Restaurant.new( user_id: user.id, category_id: Category.second.id  )
  restaurants_without_images.user_id = user.id
  restaurants_without_images.name = restaurant["empresa"]
  restaurants_without_images.phone = restaurant["tel"]
  restaurants_without_images.email = restaurant["email_principal"]
  restaurants_without_images.facebook = restaurant['facebook'].gsub(/\s+/, "")
  restaurants_without_images.instagram = restaurant['instagram'].gsub(/\s+/, "")
  restaurants_without_images.twitter = restaurant['twitter'].gsub(/\s+/, "")
  restaurants_without_images.active = restaurant["activo"]
  restaurants_without_images.price = rand(3)
  restaurants_without_images.rating = 4
  restaurants_without_images.description = restaurant["descripcion"]
  restaurants_without_images.website = restaurant["web"].gsub(/\s+/, "")
  restaurants_without_images.city = restaurant["poblacion_principal"]
  restaurants_without_images.island = restaurant["isla"].capitalize
  restaurants_without_images.mobile = restaurant["movil_principal"]
  restaurants_without_images.longitude = restaurant["lon"]
  restaurants_without_images.latitude = restaurant["lat"]
  restaurants_without_images.api_id = restaurant["id"]
  restaurants_without_images.tag_list.add(['Steakhouse', 'Mexican', 'Italian', 'Indian', 'Chinese', 'Thai', 'French', 'Seafood'].sample)
  restaurants_without_images.opening_hours_morning = DateTime.parse('9:00:00+00:00')
  restaurants_without_images.closing_hours_morning = DateTime.parse('14:00:00+00:00')
  restaurants_without_images.opening_hours_afternoon = DateTime.parse('19:00+00:00')
  restaurants_without_images.closing_hours_afternoon = DateTime.parse('00:00+00:00')
  restaurants_without_images.save
end

puts 'Creating cafes...'

cafes.each do |restaurant|
  restaurants_without_images = Restaurant.new( user_id: user.id, category_id: Category.third.id  )
  restaurants_without_images.user_id = user.id
  restaurants_without_images.name = restaurant["empresa"]
  restaurants_without_images.phone = restaurant["tel"]
  restaurants_without_images.email = restaurant["email_principal"]
  restaurants_without_images.facebook = restaurant['facebook'].gsub(/\s+/, "")
  restaurants_without_images.instagram = restaurant['instagram'].gsub(/\s+/, "")
  restaurants_without_images.twitter = restaurant['twitter'].gsub(/\s+/, "")
  restaurants_without_images.active = restaurant["activo"]
  restaurants_without_images.price = rand(3)
  restaurants_without_images.rating = 4
  restaurants_without_images.description = restaurant["descripcion"]
  restaurants_without_images.website = restaurant["web"].gsub(/\s+/, "")
  restaurants_without_images.city = restaurant["poblacion_principal"]
  restaurants_without_images.island = restaurant["isla"].capitalize
  restaurants_without_images.mobile = restaurant["movil_principal"]
  restaurants_without_images.longitude = restaurant["lon"]
  restaurants_without_images.latitude = restaurant["lat"]
  restaurants_without_images.api_id = restaurant["id"]
  restaurants_without_images.tag_list.add(['Steakhouse', 'Mexican', 'Italian', 'Indian', 'Chinese', 'Thai', 'French', 'Seafood'].sample)
  restaurants_without_images.opening_hours_morning = DateTime.parse('9:00:00+00:00')
  restaurants_without_images.closing_hours_morning = DateTime.parse('14:00:00+00:00')
  restaurants_without_images.opening_hours_afternoon = DateTime.parse('19:00+00:00')
  restaurants_without_images.closing_hours_afternoon = DateTime.parse('00:00+00:00')
  restaurants_without_images.save
end



puts 'Finished!'
