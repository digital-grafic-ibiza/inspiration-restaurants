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
puts 'Destroying users'
User.destroy_all
puts 'Creating admin user'
user = User.first_or_initialize(email: "admin@admin.com", password: "admin1")
user.save


puts 'Creating restaurants...'

restaurants.each do |restaurant|
  restaurants_without_images = Restaurant.create!(
    user_id: user.id,
    name: restaurant["empresa"],
    address: "#{restaurant["direccion_principal"]}, #{restaurant["poblacion_principal"]}, #{restaurant["isla"].capitalize}",
    # zipcode: "07800", # => need to us geocoding for this
    phone: restaurant["tel"],
    email: restaurant["email_principal"],
    facebook: "https://www.facebook.com/#{restaurant['facebook'].gsub(/\s+/, "")}",
    instagram: "https://www.instagram.com/#{restaurant['instagram'].gsub(/\s+/, "")}",
    twitter: "https://www.twitter.com/#{restaurant['twitter'].gsub(/\s+/, "")}",
    active: restaurant["activo"],
    price: "€",
    rating: 4,
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis nec ante eget massa placerat mollis. Sed a ipsum dapibus, interdum nulla id, ullamcorper augue. Donec at pulvinar lacus. Suspendisse potenti. Donec feugiat enim at accumsan eleifend. Donec consequat, quam a auctor consectetur, tellus nunc semper dui, at tempus urna justo non ex. Ut leo nisi, molestie vitae sem nec, placerat fringilla elit. Vivamus molestie enim est, id condimentum magna scelerisque in. Ut ac porta sem. Proin sed ligula eros. Sed eu ex leo. Suspendisse a dignissim arcu, non pulvinar arcu.",
    website: restaurant["web"],
    city: restaurant["poblacion_principal"],
    island: restaurant["isla"].capitalize,
    mobile: restaurant["movil_principal"],
    category: "restaurant",
    featured: true
  )

  # 4.times do
  #   image = Dir.children("../../practice/images").sample
  #   d = Dir.new("../../practice/images/")
  #   path = d.path + image
  #   restaurants_without_images.images.attach(
  #     io: File.open(path),
  #     filename: image
  #   )
  # end
end

puts 'Creating beach restaurants...'

beach_restaurants.each do |restaurant|
  restaurants_without_images = Restaurant.create!(
    user_id: user.id,
    name: restaurant["empresa"],
    address: "#{restaurant["direccion_principal"]}, #{restaurant["poblacion_principal"]}, #{restaurant["isla"].capitalize}",
    # zipcode: "07800", # => need to us geocoding for this
    phone: restaurant["tel"],
    email: restaurant["email_principal"],
    facebook: "https://www.facebook.com/#{restaurant['facebook'].gsub(/\s+/, "")}",
    instagram: "https://www.instagram.com/#{restaurant['instagram'].gsub(/\s+/, "")}",
    twitter: "https://www.twitter.com/#{restaurant['twitter'].gsub(/\s+/, "")}",
    active: restaurant["activo"],
    price: "€",
    rating: 4,
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis nec ante eget massa placerat mollis. Sed a ipsum dapibus, interdum nulla id, ullamcorper augue. Donec at pulvinar lacus. Suspendisse potenti. Donec feugiat enim at accumsan eleifend. Donec consequat, quam a auctor consectetur, tellus nunc semper dui, at tempus urna justo non ex. Ut leo nisi, molestie vitae sem nec, placerat fringilla elit. Vivamus molestie enim est, id condimentum magna scelerisque in. Ut ac porta sem. Proin sed ligula eros. Sed eu ex leo. Suspendisse a dignissim arcu, non pulvinar arcu.",
    website: restaurant["web"],
    city: restaurant["poblacion_principal"],
    island: restaurant["isla"].capitalize,
    mobile: restaurant["movil_principal"],
    category: "beach restaurant"
  )

  # 4.times do
  #   image = Dir.children("../../practice/images").sample
  #   d = Dir.new("../../practice/images/")
  #   path = d.path + image
  #   restaurants_without_images.images.attach(
  #     io: File.open(path),
  #     filename: image
  #   )
  # end
end

puts 'Creating cafes...'

cafes.each do |restaurant|
  restaurants_without_images = Restaurant.create!(
    user_id: user.id,
    name: restaurant["empresa"],
    address: "#{restaurant["direccion_principal"]}, #{restaurant["poblacion_principal"]}, #{restaurant["isla"].capitalize}",
    # zipcode: "07800", # => need to us geocoding for this
    phone: restaurant["tel"],
    email: restaurant["email_principal"],
    facebook: "https://www.facebook.com/#{restaurant['facebook'].gsub(/\s+/, "")}",
    instagram: "https://www.instagram.com/#{restaurant['instagram'].gsub(/\s+/, "")}",
    twitter: "https://www.twitter.com/#{restaurant['twitter'].gsub(/\s+/, "")}",
    active: restaurant["activo"],
    price: "€",
    rating: 4,
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis nec ante eget massa placerat mollis. Sed a ipsum dapibus, interdum nulla id, ullamcorper augue. Donec at pulvinar lacus. Suspendisse potenti. Donec feugiat enim at accumsan eleifend. Donec consequat, quam a auctor consectetur, tellus nunc semper dui, at tempus urna justo non ex. Ut leo nisi, molestie vitae sem nec, placerat fringilla elit. Vivamus molestie enim est, id condimentum magna scelerisque in. Ut ac porta sem. Proin sed ligula eros. Sed eu ex leo. Suspendisse a dignissim arcu, non pulvinar arcu.",
    website: restaurant["web"],
    city: restaurant["poblacion_principal"],
    island: restaurant["isla"].capitalize,
    mobile: restaurant["movil_principal"],
    category: "cafe"
  )

  # 4.times do
  #   image = Dir.children("../../practice/images").sample
  #   d = Dir.new("../../practice/images/")
  #   path = d.path + image
  #   restaurants_without_images.images.attach(
  #     io: File.open(path),
  #     filename: image
  #   )
  # end
end



puts 'Finished!'
