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
    if params[:query].present?
      if @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).search_by_name_city_or_island(params[:query]).present?
        @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).search_by_name_city_or_island(params[:query])
        markers(@restaurants)
      else
        render :no_results_search
      end
    else
      @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).all.order(:name)
      markers(@restaurants)
    end
  end

  def index_ibiza
    @filter_ibiza = filter_ibiza(@restaurants)
    if @filter_ibiza.nil? || @filter_ibiza.blank?
      render :no_results
    else
      @filter_ibiza
    end
  end

  def index_formentera
    @filter_formentera = filter_formentera(@restaurants)
    if @filter_formentera.nil? || @filter_formentera.blank?
      render :no_results
    else
      @filter_formentera
    end
  end

  def ibiza
    @restaurants = Restaurant.where(featured: true)
    @ibiza_town = Restaurant.where(zipcode: "07800") || Restaurant.where(geo_city: 'Ibiza Town')
    @santa_eulalia = Restaurant.where(zipcode: ["07840", "07849"])
    @san_jose = Restaurant.where(zipcode: ["07817", "07818", "07829", "07830", "E-07830", "07839"])
    @san_antonio = Restaurant.where(zipcode: ["07820", "07816"])
    @san_juan = Restaurant.where(zipcode: ["07240", "07810", "07815"])
  end

  def restaurant_ibiza
    @filter_ibiza = filter_ibiza(@restaurants)
    if @filter_ibiza.nil? || @filter_ibiza.blank?
      render :no_results
    else
      @filter_ibiza
    end
  end

  def beach_restaurant_ibiza
    @filter_ibiza = filter_ibiza(@restaurants)
    if @filter_ibiza.nil? || @filter_ibiza.blank?
      render :no_results
    else
      @filter_ibiza
    end
  end

  def cafe_ibiza
    @filter_ibiza = filter_ibiza(@restaurants)
    if @filter_ibiza.nil? || @filter_ibiza.blank?
      render :no_results
    else
      @filter_ibiza
    end
  end

  def formentera
    @restaurants = Restaurant.where(featured: true)
    @es_calo = Restaurant.where(zipcode: ["07872"])
    @san_francisco = Restaurant.where(zipcode: ["07860"])
    @la_savina = Restaurant.where(zipcode: ["07870"])
    @es_pujols_sant_ferran = Restaurant.where(zipcode: ["07871"])
    @el_pilar = Restaurant.where(zipcode: ["07872"])
  end

  def restaurant_formentera
    @filter_formentera = filter_formentera(@restaurants)
    if @filter_formentera.nil? || @filter_formentera.blank?
      render :no_results
    else
      @filter_formentera
    end
  end

  def beach_restaurant_formentera
    @filter_formentera = filter_formentera(@restaurants)
    if @filter_formentera.nil? || @filter_formentera.blank?
      render :no_results
    else
      @filter_formentera
    end
  end

  def cafe_formentera
    @filter_formentera = filter_formentera(@restaurants)
    if @filter_formentera.nil? || @filter_formentera.blank?
      render :no_results
    else
      @filter_formentera
    end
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

  def filter(restaurants)
    @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).all.order(:name)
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
      @restaurants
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

  def filter_formentera(restaurants)
    @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).where(island: 'Formentera')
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
      results_formentera
    end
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
