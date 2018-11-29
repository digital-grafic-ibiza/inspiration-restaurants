class Restaurant < ApplicationRecord
  belongs_to :user
  has_many_attached :images
  acts_as_taggable_on :tags

  # Validations
  validates :name, presence: true, uniqueness: true, length: { minimum: 2 }
  validates :address, uniqueness: true
  validates :zipcode, zipcode: { country_code: :es }, presence: true
  validates :city, presence: true
  validates :island, inclusion: { in: ["Ibiza", "Formentera"] }
  # validates :price, inclusion: { in: [1, 2, 3] }
  validates :website, format: { with: /https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{2,256}\.[a-z]{2,4}\b([-a-zA-Z0-9@:%_\+.~#?&\\=]*)/,
    message: "only allows url links" } , allow_blank: true
  validates :rating, inclusion: { in: [1, 2, 3, 4, 5] }
  validates :description, presence: true, allow_blank: false, length: { minimum: 100 }
  validates :facebook, format: { with: /https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{2,256}\.[a-z]{2,4}\b([-a-zA-Z0-9@:%_\+.~#?&\\=]*)/,
    message: "only allows url links" } , allow_blank: true
  validates :instagram, format: { with: /https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{2,256}\.[a-z]{2,4}\b([-a-zA-Z0-9@:%_\+.~#?&\\=]*)/,
      message: "only allows url links" } , allow_blank: true
  validates :twitter, format: { with: /https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{2,256}\.[a-z]{2,4}\b([-a-zA-Z0-9@:%_\+.~#?&\\=]*)/,
    message: "only allows url links" }, allow_blank: true
end
