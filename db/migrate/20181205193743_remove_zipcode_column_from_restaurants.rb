class RemoveZipcodeColumnFromRestaurants < ActiveRecord::Migration[5.2]
  def change
    remove_column :restaurants, :zipcode
  end
end
