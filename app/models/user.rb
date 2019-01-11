class User < ApplicationRecord
  has_many :restaurants
  has_many :bookings, dependent: :destroy
  has_one_attached :avatar
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  acts_as_voter

  # validates :first_name, presence: true
  # validates :last_name, presence: true
  # validates :avatar, attached: true, content_type: ['image/png', 'image/jpg', 'image/jpeg'], presence: true
end
