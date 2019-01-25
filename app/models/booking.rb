class Booking < ApplicationRecord
  belongs_to :user
  belongs_to :restaurant

  # Validations
  validates :full_name, presence: true
  validates :date, presence: true
  validate :date, :time_cannot_be_in_the_past
  # validate :time, :time_cannot_be_in_the_past
  validates :number_of_persons, presence: true
  validates :phone_number, presence: true

  def time_cannot_be_in_the_past
    now_in_2_hours = Time.now + 120.minutes
    if date.present? && date < Date.today
      errors.add(:date, "date can't be in the past")
    elsif date.hour < now_in_2_hours.hour
      errors.add(:date, "must be at least 2 hours in the future")
    end
  end
end
