class AddZipcodeBack < ActiveRecord::Migration[5.2]
  def change
    add_column :restaurants, :zipcode, :string
  end
end
