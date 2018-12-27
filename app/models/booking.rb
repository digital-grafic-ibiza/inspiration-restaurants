class Booking < ApplicationRecord
  belongs_to :user
  belongs_to :restaurant

  # Validations
  validates :full_name, presence: true
  validates :date, presence: true
  validates :time, presence: true
  validates :number_of_persons, presence: true
  validates :phone_number, presence: true

end
