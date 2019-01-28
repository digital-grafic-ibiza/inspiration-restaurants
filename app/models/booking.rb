class Booking < ApplicationRecord
  belongs_to :user
  belongs_to :restaurant

  # Validations
  validates :full_name, presence: true
  validates :date, presence: true
  validate :date, :time_cannot_be_in_the_past
  validates :number_of_persons, presence: true
  validates :phone_number, presence: true

  def time_cannot_be_in_the_past
    booking = self
    start_morning = booking.restaurant.opening_hours_morning.hour
    end_morning = booking.restaurant.closing_hours_morning.hour
    start_afternoon = booking.restaurant.opening_hours_afternoon.hour
    end_afternoon = booking.restaurant.closing_hours_afternoon.hour
    end_afternoon += 24 if end_afternoon <= start_afternoon
    now_in_2_hours = Time.now + 120.minutes
    if date.present? && date < Date.today
      errors.add(:date, "date can't be in the past")
    elsif (start_morning..end_morning).exclude?(date.hour)  && (start_afternoon..end_afternoon).exclude?(date.hour)
      errors.add(:date, "restaurant not open at this time")
    elsif date < now_in_2_hours
      errors.add(:date, "must be at least 2 hours in the future")
    end
  end
end
