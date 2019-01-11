class ChangePriceToInteger < ActiveRecord::Migration[5.2]
  def change
    remove_column :restaurants, :price, :string
    add_column :restaurants, :price, :integer, default: 0
  end
end
