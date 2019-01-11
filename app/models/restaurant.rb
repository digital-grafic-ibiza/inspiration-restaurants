class Restaurant < ApplicationRecord
  belongs_to :user
  belongs_to :category
  has_many :bookings, dependent: :destroy
  has_many_attached :images
  acts_as_taggable_on :tags
  acts_as_votable
  geocoded_by :address
  after_validation :geocode, if: :will_save_change_to_address?
  reverse_geocoded_by :latitude, :longitude, address: :full_address
  after_validation :reverse_geocode
  after_validation :save_city_zipcode, :assign_zipcode_to_municipal

  include Filterable
  enum price: [:cheap, :moderate, :expensive]

  scope :price, -> (price) { where price: price }
  scope :municipal, -> (municipal) { where("municipal like ?", "%#{municipal}%") }

  def save_city_zipcode
    self.zipcode = Geocoder.search([self.latitude, self.longitude]).first.data["address"]["postcode"] if self.zipcode.present?
  end

  def assign_zipcode_to_municipal
    case self.zipcode
    when "07800"
      return self.municipal = "Ibiza"
    when "07840", "07849"
      return self.municipal = "Santa Eulalia del Río"
    when "07817", "07818", "07829", "07830", "E-07830", "07839", "07850"
      return self.municipal = "San José"
    when "07820", "07816"
      return self.municipal = "San Antonio Abad"
    when "07240", "07810", "07815"
      return self.municipal = "San Juan Bautista"
    when "07872"
      return self.municipal = "Es Caló de Sant Agustí"
    when "07860"
      return self.municipal = "San Francisco Javier"
    when "07870"
      return self.municipal = "La Savina"
    when "07871"
      return self.municipal = "Es Pujols / Sant Ferran de Ses Roques"
    when "07872"
      return self.municipal = "El Pilar de La Mola"
    else
      return self.municipal = ""
    end
  end

  ISLANDS = ["Ibiza", "Formentera"]
  PRICES = ["cheap", "moderate", "expensive"]
  MUNICIPALS_IBIZA = ["Ibiza", "Santa Eulalia del Río", "San José", "San Antonio Abad","San Juan Bautista"]
  MUNICIPALS_FORMENTERA = ["Es Caló de Sant Agustí", "San Francisco Javier", "La Savina", "Es Pujols / Sant Ferran de Ses Roques", "El Pilar de La Mola"]
  # Validations
  # validates :name, presence: true, length: { minimum: 2 }
  # validates :island, inclusion: { in: ISLANDS }
  # validates :price, inclusion: { in: PRICES }
  # validates :website, format: { with: /\A(http|ftp|https)?(\:\/\/)?[\w-]+(\.[\w-]+)+([\w.,@?^!=%&amp;:\/~+#-]*[\w@?^=%&amp;\/~+#-])+$\z/,
  #   message: "only allows url links" } , allow_blank: true, presence: false
  # validates :rating, inclusion: { in: [1, 2, 3, 4, 5] }
  # validates :description, presence: true, allow_blank: false
  # validates :images, attached: true, content_type: ['image/png', 'image/jpg', 'image/jpeg'], allow_blank: true, presence: false

  include PgSearch
  pg_search_scope :search_by_name_city_or_island,
      :against => {
        :name => 'B',
        :municipal => 'A'
      },
      :associated_against => {
         :tags => { :name => 'C' }
        },
      :using => {
        :tsearch => { :prefix => true, :dictionary => "simple" },
        :trigram => {
          :threshold => 0.5,
          :only => [ :name, :municipal ]
        }
      },
      :ignoring => :accents,
      :ranked_by => ":trigram"

end
