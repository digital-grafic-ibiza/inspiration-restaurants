class AddCategoryReferenceToRestaurant < ActiveRecord::Migration[5.2]
  def change
    add_reference :restaurants, :category, foreign_key: true
    remove_column :restaurants, :category
  end
end
