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
user = User.first_or_initialize(email: "admin@admin.com", password: "admin1", first_name: "Owen", last_name: "Moss", admin: true)
user.avatar.attach(io: File.open("app/assets/images/avatar_owen.jpg"), filename: "avatar_owen.jpg")
user.save


puts 'Creating restaurants...'

restaurants.each do |restaurant|
  restaurants_without_images = Restaurant.create!(
    user_id: user.id,
    name: restaurant["empresa"],
    # address: restaurant["direccion_principal"],
    phone: restaurant["tel"],
    email: restaurant["email_principal"],
    facebook: restaurant['facebook'].gsub(/\s+/, ""),
    instagram: restaurant['instagram'].gsub(/\s+/, ""),
    twitter: restaurant['twitter'].gsub(/\s+/, ""),
    active: restaurant["activo"],
    price: ["€", "€€", "€€€"].sample,
    rating: 4,
    description: restaurant["descripcion"],
    website: restaurant["web"].gsub(/\s+/, ""),
    city: restaurant["poblacion_principal"],
    island: restaurant["isla"].capitalize,
    mobile: restaurant["movil_principal"],
    category: "restaurant",
    longitude: restaurant["lon"],
    latitude: restaurant["lat"],
    featured: true,
    api_id: restaurant["id"],
    tag_list: ['Steakhouse', 'Mexican', 'Italian', 'Indian', 'Chinese', 'Thai', 'French', 'Seafood'].sample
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

puts 'Creating beach clubs...'

beach_restaurants.each do |restaurant|
  restaurants_without_images = Restaurant.create!(
    user_id: user.id,
    name: restaurant["empresa"],
    # address: restaurant["direccion_principal"],
    phone: restaurant["tel"],
    email: restaurant["email_principal"],
    facebook: restaurant['facebook'].gsub(/\s+/, ""),
    instagram: restaurant['instagram'].gsub(/\s+/, ""),
    twitter: restaurant['twitter'].gsub(/\s+/, ""),
    active: restaurant["activo"],
    price: ["€", "€€", "€€€"].sample,
    rating: 4,
    description: restaurant["descripcion"],
    website: restaurant["web"].gsub(/\s+/, ""),
    city: restaurant["poblacion_principal"],
    island: restaurant["isla"].capitalize,
    mobile: restaurant["movil_principal"],
    category: "beach club",
    longitude: restaurant["lon"],
    latitude: restaurant["lat"],
    api_id: restaurant["id"],
    tag_list: ['Steakhouse', 'Mexican', 'Italian', 'Indian', 'Chinese', 'Thai', 'French', 'Seafood'].sample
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
    # address: restaurant["direccion_principal"],
    phone: restaurant["tel"],
    email: restaurant["email_principal"],
    facebook: restaurant['facebook'].gsub(/\s+/, ""),
    instagram: restaurant['instagram'].gsub(/\s+/, ""),
    twitter: restaurant['twitter'].gsub(/\s+/, ""),
    active: restaurant["activo"],
    price: ["€", "€€", "€€€"].sample,
    rating: 4,
    description: restaurant["descripcion"],
    website: restaurant["web"].gsub(/\s+/, ""),
    city: restaurant["poblacion_principal"],
    island: restaurant["isla"].capitalize,
    mobile: restaurant["movil_principal"],
    category: "cafe",
    longitude: restaurant["lon"],
    latitude: restaurant["lat"],
    api_id: restaurant["id"],
    tag_list: ['Steakhouse', 'Mexican', 'Italian', 'Indian', 'Chinese', 'Thai', 'French', 'Seafood'].sample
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
