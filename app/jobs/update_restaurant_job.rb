class UpdateRestaurantJob < ApplicationJob
  queue_as :default

  def perform(restaurant_id)
    restaurant = Restaurant.find(restaurant_id)
    puts "Calling Ibiza Fomentera API for #{restaurant.name}..."
    require 'json'
    require 'open-uri'
    puts 'Calling API...'
    url_ad = 'https://ibizaformentera-api.herokuapp.com/api/v1/ads/' + restaurant.api_id.to_s
    ad_serialized = open(url_ad).read
    ad = JSON.parse(ad_serialized)
    restaurant.update!(
      name: ad["empresa"],
      phone: ad["tel"],
      email: ad["email_principal"],
      facebook: ad['facebook'].gsub(/\s+/, ""),
      instagram: ad['instagram'].gsub(/\s+/, ""),
      twitter: ad['twitter'].gsub(/\s+/, ""),
      active: ad["activo"],
      price: "€",
      rating: 4,
      description: ad["descripcion"],
      website: ad["web"].gsub(/\s+/, ""),
      city: ad["poblacion_principal"],
      island: ad["isla"].capitalize,
      mobile: ad["movil_principal"],
      longitude: ad["lon"],
      latitude: ad["lat"],
      featured: true
    )
    puts "Done! Updated #{restaurant.name}"
  end
end
