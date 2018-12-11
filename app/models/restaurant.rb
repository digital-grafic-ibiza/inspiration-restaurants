class Restaurant < ApplicationRecord
  geocoded_by :address
  after_validation :geocode, if: :will_save_change_to_address?
  reverse_geocoded_by :latitude, :longitude
  after_validation :reverse_geocode, if: :will_save_change_to_address?
  belongs_to :user
  has_many_attached :images
  acts_as_taggable_on :tags

  # Validations
  validates :name, presence: true, length: { minimum: 2 }
  validates :address, presence: true
  validates :island, inclusion: { in: ["Ibiza", "Formentera"] }
  # validates :price, inclusion: { in: [1, 2, 3] }
  # validates :website, format: { with: /\A(http|ftp|https)?(\:\/\/)?[\w-]+(\.[\w-]+)+([\w.,@?^!=%&amp;:\/~+#-]*[\w@?^=%&amp;\/~+#-])+$\z/,
  #   message: "only allows url links" } , allow_blank: true
  # validates :rating, inclusion: { in: [1, 2, 3, 4, 5] }
  # validates :description, presence: true, allow_blank: false, length: { minimum: 50 }
  # validates :facebook, format: { with: /\A(http|ftp|https)?(\:\/\/)?[\w-]+(\.[\w-]+)+([\w.,@?^!=%&amp;:\/~+#-]*[\w@?^=%&amp;\/~+#-])+$\z/,
  #   message: "only allows url links" } , allow_blank: true
  # validates :instagram, format: { with: /\A(http|ftp|https)?(\:\/\/)?[\w-]+(\.[\w-]+)+([\w.,@?^!=%&amp;:\/~+#-]*[\w@?^=%&amp;\/~+#-])+$\z/,
  #     message: "only allows url links" } , allow_blank: true
  # validates :twitter, format: { with: /\A(http|ftp|https)?(\:\/\/)?[\w-]+(\.[\w-]+)+([\w.,@?^!=%&amp;:\/~+#-]*[\w@?^=%&amp;\/~+#-])+$\z/,
  #   message: "only allows url links" }, allow_blank: true
  # validates :images, attached: true, content_type: ['image/png', 'image/jpg', 'image/jpeg']
  include PgSearch
  pg_search_scope :search_by_name_city_or_island,
      :against => [ :name, :city, :island ],
      :using => {
        :tsearch => { :prefix => true },
        :trigram => {
          :threshold => 0.1,
          :only => [ :name, :city, :island ]
        }
      },
      :ignoring => :accents,
      :ranked_by => ":trigram"

end
