class ChangeClomnsLongitudeAndLatitude < ActiveRecord::Migration[5.2]
  def change
    change_column :restaurants, :longitude, :float
    change_column :restaurants, :latitude, :float
  end
end
