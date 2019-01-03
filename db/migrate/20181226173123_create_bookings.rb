class CreateBookings < ActiveRecord::Migration[5.2]
  def change
    create_table :bookings do |t|
      t.string :full_name
      t.string :email
      t.datetime :date
      t.datetime :time
      t.integer :number_of_persons
      t.string :phone_number
      t.text :special_requests
      t.references :user, foreign_key: true
      t.references :restaurant, foreign_key: true

      t.timestamps
    end
  end
end
