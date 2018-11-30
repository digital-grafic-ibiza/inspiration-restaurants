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
  restaurant = Restaurant.create(
    user_id: user.id,
    name: restaurant["empresa"],
    address: restaurant["direccion_principal"],
    zipcode: "07800",
    phone: restaurant["tel"],
    email: restaurant["email_principal"],
    facebook: "https://www.facebook.com/#{restaurant['facebook']}",
    instagram: "https://www.instagram.com/#{restaurant['instagram']}",
    twitter: "https://www.twitter.com/#{restaurant['twitter']}",
    active: restaurant["activo"],
    price: "€",
    rating: 4,
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis nec ante eget massa placerat mollis. Sed a ipsum dapibus, interdum nulla id, ullamcorper augue. Donec at pulvinar lacus. Suspendisse potenti. Donec feugiat enim at accumsan eleifend. Donec consequat, quam a auctor consectetur, tellus nunc semper dui, at tempus urna justo non ex. Ut leo nisi, molestie vitae sem nec, placerat fringilla elit. Vivamus molestie enim est, id condimentum magna scelerisque in. Ut ac porta sem. Proin sed ligula eros. Sed eu ex leo. Suspendisse a dignissim arcu, non pulvinar arcu.",
    website: restaurant["web"],
    city: "Ibiza",
    island: restaurant["isla"]
  )
  4.times do |i|
    restaurant.images.attach(
      io: File.open('../../practice/images/lily-banse-365344-unsplash.jpg'),
      filename: 'lily-banse-365344-unsplash.jpg',
      content_type: 'application/jpg'
    )
  end
end


puts 'Finished!'
