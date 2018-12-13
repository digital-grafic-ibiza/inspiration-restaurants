namespace :restaurant do
  desc "Updating all restaurants with API (async)"
  task :update_all => :environment do
    restaurants = Restaurant.all
    puts "Enqueuing update of #{restaurants.size} restaurants..."
    restaurants.each do |restaurant|
      UpdateRestaurantJob.perform_later(restaurant.id)
    end
    # rake task will return when all jobs are _enqueued_ (not done).
  end
end
