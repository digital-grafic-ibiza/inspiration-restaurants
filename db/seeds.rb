require 'json'
require 'open-uri'

url = 'https://ibizaformentera-api.herokuapp.com/api/v1/ads'
restaurants_serialized = open(url).read
restaurants = JSON.parse(restaurants_serialized)

puts 'Cleaning database...'
Restaurant.destroy_all
User.destroy_all
user = User.first_or_initialize(email: "admin@admin.com", password: "admin1")
user.save


puts 'Creating restaurants...'

restaurants.each do |restaurant|
  Restaurant.create!(
    user_id: user.id,
    name: restaurant["empresa"],
    address: restaurant["direccion_principal"],
    phone: restaurant["tel"],
    email: restaurant["email_principal"],
    facebook: restaurant["facebook"],
    instagram: restaurant["instagram"]
  )

end


puts 'Finished!'
