class Booking < ApplicationRecord
  belongs_to :user
  belongs_to :restaurant

  # Validations
  validates :full_name, presence: true
  validates :date, presence: true
  validate :date, :date_cannot_be_in_the_past
  validates :time, presence: true
  validate :time, :time_cannot_be_in_the_past
  validates :number_of_persons, presence: true
  validates :phone_number, presence: true

  def date_cannot_be_in_the_past
    if date.present? && date < Date.today
      errors.add(:date, "can't be in the past")
    end
  end

  def time_cannot_be_in_the_past
    now_in_2_hours = Time.now + 120.minutes
    if time.present? && time.utc.strftime( '%l %M' ) < now_in_2_hours.utc.strftime( '%l %M' )
      errors.add(:time, "must be at least 2 hours in the future")
    end
  end


end
