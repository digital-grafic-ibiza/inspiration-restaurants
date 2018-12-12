class RemoveStyleFromRestaurants < ActiveRecord::Migration[5.2]
  def change
    remove_column :restaurants, :style
  end
end
