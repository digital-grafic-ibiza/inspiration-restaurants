class RestaurantsController < ApplicationController
  skip_before_action :authenticate_user!, only: [
    :index,
    :show,
    :featured,
    :ibiza,
    :formentera,
    :restaurant_ibiza,
    :beach_restaurant_ibiza,
    :cafe_ibiza,
    :restaurant_formentera,
    :beach_restaurant_formentera,
    :cafe_formentera,
    :tagged,
    :index_ibiza,
    :index_formentera
  ]
  before_action :set_restaurant, only: [ :show, :edit, :update, :destroy, :vote, :unvote ]

  def index
    @restaurants = Restaurant.where(nil) # creates an anonymous scope
    filtering_params(params).each do |key, value|
      @restaurants = @restaurants.public_send(key, value) if value.present?
      markers(@restaurants)
    end


    # if params[:query].present?
    #   if @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).search_by_name_city_or_island(params[:query]).present?
    #     @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).search_by_name_city_or_island(params[:query])
    #     markers(@restaurants)
    #   else
    #     render :no_results_search
    #   end
    # else
    #   @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).all.order(:name)
    #   markers(@restaurants)
    # end
  end

  def index_ibiza
    @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).where(island: 'Ibiza')
    markers(@restaurants)
  end

  def restaurant_ibiza
    restaurants = Restaurant.where.not(latitude: nil, longitude: nil).where(island: 'Ibiza')
    @restaurants = restaurants.where(category: "restaurant")
    markers(@restaurants)
  end

  def beach_club_ibiza
    restaurants = Restaurant.where.not(latitude: nil, longitude: nil).where(island: 'Ibiza')
    @restaurants = restaurants.where(category: "beach club")
    markers(@restaurants)
  end

  def cafe_ibiza
    restaurants = Restaurant.where.not(latitude: nil, longitude: nil).where(island: 'Ibiza')
    @restaurants = restaurants.where(category: "cafe")
    markers(@restaurants)
  end

  def index_formentera
    @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).where(island: 'Formentera')
    markers(@restaurants)
    @filter_formentera = filter_formentera(@restaurants)
  end

  def restaurant_formentera

  end

  def beach_restaurant_formentera

  end

  def cafe_formentera

  end

  def featured
    @restaurants = Restaurant.where(featured: true)
  end

  def tagged
    if params[:tag].present?
      @restaurants = Restaurant.tagged_with(params[:tag])
      markers(@restaurants)
    else
      @filter = filter(@restaurants)
      if @filter.nil? || @filter.blank?
        render :no_results
      else
        @filter
      end
    end
  end

  def vote
    @restaurant.liked_by current_user
    redirect_back fallback_location: root_path
  end

  def unvote
    @restaurant.unliked_by current_user
    redirect_back fallback_location: root_path
  end

  def show
    @related_restaurants = @restaurant.find_related_tags
    @markers = [{
      lng: @restaurant.longitude,
      lat: @restaurant.latitude,
      infoWindow: { content: render_to_string(partial: "/restaurants/map_window", locals: { restaurant: @restaurant }) }
    }]
  end

  def new
    @restaurant = Restaurant.new
  end

  def create
    @restaurant = Restaurant.new(restaurant_params)
    @restaurant.user = current_user
    if @restaurant.save
      redirect_to restaurant_path(@restaurant)
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @restaurant.update(restaurant_params)
      redirect_to restaurant_path(@restaurant)
    else
      render :edit
    end
  end

  def destroy
    @restaurant.destroy
    redirect_to restaurants_path
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:id])
  end

  def results_ibiza
    if params[:query].present?
      @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).where(island: 'Ibiza').where(category: params[:query])
      markers(@restaurants)
    end
  end

  def results_formentera
    if params[:query].present?
      @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).where(island: 'Formentera').where(category: params[:query])
      markers(@restaurants)
    end
  end

  def markers(restaurants)
    if @restaurants
      @markers = @restaurants.map do |restaurant|
        {
         lng: restaurant.longitude,
         lat: restaurant.latitude,
         infoWindow: { content: render_to_string(partial: "/restaurants/map_window", locals: { restaurant: restaurant }) }
        }
      end
    elsif @restaurants_ibiza
      @markers = @restaurants_ibiza.map do |restaurant|
        {
         lng: restaurant.longitude,
         lat: restaurant.latitude,
         infoWindow: { content: render_to_string(partial: "/restaurants/map_window", locals: { restaurant: restaurant }) }
        }
      end
    else
       @markers = @restaurants_formentera.map do |restaurant|
        {
         lng: restaurant.longitude,
         lat: restaurant.latitude,
         infoWindow: { content: render_to_string(partial: "/restaurants/map_window", locals: { restaurant: restaurant }) }
        }
      end
    end
  end

  def filter_ibiza(restaurants)
    @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).where(island: 'Ibiza')
    if params[:tags].present? && params[:price] == "" && params[:municipal] == ""
      @restaurants = @restaurants.search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:price].present? && params[:tags] == "" && params[:municipal] == ""
      @restaurants = @restaurants.where(price: params[:price])
      markers(@restaurants)
    elsif params[:municipal].present? && params[:tags] == "" && params[:price] == ""
      @restaurants = @restaurants.where(municipal: params[:municipal])
      markers(@restaurants)
    elsif params[:tags].present? && params[:price].present? && params[:municipal] == ""
      @restaurants = @restaurants.where(price: params[:price]).search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:tags].present? && params[:price] == "" && params[:municipal].present?
      @restaurants = @restaurants.where(municipal: params[:municipal]).search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:tags] == "" && params[:price].present? && params[:municipal].present?
      @restaurants = @restaurants.where(municipal: params[:municipal]).where(price: params[:price])
      markers(@restaurants)
    elsif params[:tags].present? && params[:price].present? && params[:municipal].present?
      @restaurants = @restaurants.where(municipal: params[:municipal]).where(price: params[:price]).search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:tags].present?
      @restaurants = @restaurants.search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    else
      results_ibiza
    end
  end

  def filter_ibiza_restaurants(restaurants)
    @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).where(island: 'Ibiza').where(category: 'restaurant')
    if params[:tags].present? && params[:price] == "" && params[:municipal] == ""
      @restaurants = @restaurants.search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:price].present? && params[:tags] == "" && params[:municipal] == ""
      @restaurants = @restaurants.where(price: params[:price])
      markers(@restaurants)
    elsif params[:municipal].present? && params[:tags] == "" && params[:price] == ""
      @restaurants = @restaurants.where(municipal: params[:municipal])
      markers(@restaurants)
    elsif params[:tags].present? && params[:price].present? && params[:municipal] == ""
      @restaurants = @restaurants.where(price: params[:price]).search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:tags].present? && params[:price] == "" && params[:municipal].present?
      @restaurants = @restaurants.where(municipal: params[:municipal]).search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:tags] == "" && params[:price].present? && params[:municipal].present?
      @restaurants = @restaurants.where(municipal: params[:municipal]).where(price: params[:price])
      markers(@restaurants)
    elsif params[:tags].present? && params[:price].present? && params[:municipal].present?
      @restaurants = @restaurants.where(municipal: params[:municipal]).where(price: params[:price]).search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:tags].present?
      @restaurants = @restaurants.search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    else
      results_ibiza
    end
  end

  def filter_ibiza_beach_clubs(restaurants)
    @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).where(island: 'Ibiza').where(category: 'beach club')
    if params[:tags].present? && params[:price] == "" && params[:municipal] == ""
      @restaurants = @restaurants.search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:price].present? && params[:tags] == "" && params[:municipal] == ""
      @restaurants = @restaurants.where(price: params[:price])
      markers(@restaurants)
    elsif params[:municipal].present? && params[:tags] == "" && params[:price] == ""
      @restaurants = @restaurants.where(municipal: params[:municipal])
      markers(@restaurants)
    elsif params[:tags].present? && params[:price].present? && params[:municipal] == ""
      @restaurants = @restaurants.where(price: params[:price]).search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:tags].present? && params[:price] == "" && params[:municipal].present?
      @restaurants = @restaurants.where(municipal: params[:municipal]).search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:tags] == "" && params[:price].present? && params[:municipal].present?
      @restaurants = @restaurants.where(municipal: params[:municipal]).where(price: params[:price])
      markers(@restaurants)
    elsif params[:tags].present? && params[:price].present? && params[:municipal].present?
      @restaurants = @restaurants.where(municipal: params[:municipal]).where(price: params[:price]).search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:tags].present?
      @restaurants = @restaurants.search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    else
      results_ibiza
    end
  end

  def filter_ibiza_cafes(restaurants)
    @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).where(island: 'Ibiza').where(category: 'cafe')
    if params[:tags].present? && params[:price] == "" && params[:municipal] == ""
      @restaurants = @restaurants.search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:price].present? && params[:tags] == "" && params[:municipal] == ""
      @restaurants = @restaurants.where(price: params[:price])
      markers(@restaurants)
    elsif params[:municipal].present? && params[:tags] == "" && params[:price] == ""
      @restaurants = @restaurants.where(municipal: params[:municipal])
      markers(@restaurants)
    elsif params[:tags].present? && params[:price].present? && params[:municipal] == ""
      @restaurants = @restaurants.where(price: params[:price]).search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:tags].present? && params[:price] == "" && params[:municipal].present?
      @restaurants = @restaurants.where(municipal: params[:municipal]).search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:tags] == "" && params[:price].present? && params[:municipal].present?
      @restaurants = @restaurants.where(municipal: params[:municipal]).where(price: params[:price])
      markers(@restaurants)
    elsif params[:tags].present? && params[:price].present? && params[:municipal].present?
      @restaurants = @restaurants.where(municipal: params[:municipal]).where(price: params[:price]).search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    elsif params[:tags].present?
      @restaurants = @restaurants.search_by_name_city_or_island(params[:tags])
      markers(@restaurants)
    else
      results_ibiza
    end
  end

  def filtering_params(params)
    params.slice(:price, :keyword, :municipal, tag_list: [])
  end

  def restaurant_params
    params.require(:restaurant).permit(
      :name,
      :address,
      :full_address,
      :zipcode,
      :phone,
      :email,
      :facebook,
      :instagram,
      :twitter,
      :website,
      :city,
      :island,
      :featured,
      :active,
      :style,
      :price,
      :rating,
      :longitude,
      :latitude,
      :description,
      :opening_hours_morning,
      :closing_hours_morning,
      :opening_hours_afternoon,
      :closing_hours_afternoon,
      :municipal,
      tag_list: [],
      images: []
      )
  end
end
