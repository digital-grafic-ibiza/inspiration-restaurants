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
      t.string :price
      t.integer :rating
      t.integer :longitude
      t.integer :latitude
      t.text :description
      t.string :website
      t.string :city
      t.string :island
      t.datetime :opening_hours_morning
      t.datetime :closing_hours_morning
      t.datetime :opening_hours_afternoon
      t.datetime :closing_hours_afternoon
      t.references :user, foreign_key: true

      t.timestamps
    end
  end
end
