class RemoveGeoCityFromRestaurant < ActiveRecord::Migration[5.2]
  def change
    remove_column :restaurants, :geo_city
  end
end
