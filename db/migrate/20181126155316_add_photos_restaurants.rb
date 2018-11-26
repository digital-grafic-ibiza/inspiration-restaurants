class AddPhotosRestaurants < ActiveRecord::Migration[5.2]
  def change
    add_column :restaurants, :photos, :json
  end
end
