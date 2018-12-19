class AddMunicipalToRestaurant < ActiveRecord::Migration[5.2]
  def change
    add_column :restaurants, :municipal, :string
  end
end
