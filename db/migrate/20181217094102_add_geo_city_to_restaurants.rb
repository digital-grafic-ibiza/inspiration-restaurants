class AddGeoCityToRestaurants < ActiveRecord::Migration[5.2]
  def change
    add_column :restaurants, :geo_city, :string
  end
end
