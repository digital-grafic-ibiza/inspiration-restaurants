class CreateRestaurants < ActiveRecord::Migration[5.2]
  def change
    create_table :restaurants do |t|
      t.string :name
      t.string :address
      t.string :zipcode
      t.string :phone
      t.string :email
      t.string :facebook
      t.string :instagram
      t.string :twitter
      t.boolean :featured
      t.boolean :active
      t.string :style
      t.integer :price
      t.integer :rating
      t.integer :longitude
      t.integer :latitude
      t.text :description
      t.references :user, foreign_key: true

      t.timestamps
    end
  end
end
