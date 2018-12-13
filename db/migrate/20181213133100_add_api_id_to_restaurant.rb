class AddApiIdToRestaurant < ActiveRecord::Migration[5.2]
  def change
    add_column :restaurants, :api_id, :bigint
  end
end
