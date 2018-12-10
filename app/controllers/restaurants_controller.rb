class RestaurantsController < ApplicationController
  skip_before_action :authenticate_user!, only: [ :index, :show, :featured, :ibiza, :formentera ]
  before_action :set_restaurant, only: [ :show, :edit, :update, :destroy ]

  def index
    if params[:query].present?
      @restaurants = Restaurant.search_by_name_city_or_island(params[:query])
    else
      @restaurants = Restaurant.all.order(:name)
    end
    @restaurants = Restaurant.where.not(latitude: nil, longitude: nil)

       @markers = @restaurants.map do |restaurant|
         {
           lng: restaurant.longitude,
           lat: restaurant.latitude
         }
       end
  end

  def ibiza
    if params[:query].present?
      @restaurants = Restaurant.where(island: 'Ibiza').where(category: params[:query])
    else
      @restaurants = Restaurant.where(island: 'Ibiza')
    end
    @recommendations = Restaurant.where(featured: true)
    @restaurants = Restaurant.where.not(latitude: nil, longitude: nil)

       @markers = @restaurants.map do |restaurant|
         {
           lng: restaurant.longitude,
           lat: restaurant.latitude
         }
       end
  end

  def formentera
    if params[:query].present?
      @restaurants = Restaurant.where(island: 'Formentera').where(category: params[:query])
    else
      @restaurants = Restaurant.where(island: 'Formentera')
    end
    @recommendations = Restaurant.where(featured: true)
    @restaurants = Restaurant.where.not(latitude: nil, longitude: nil)

       @markers = @restaurants.map do |restaurant|
         {
           lng: restaurant.longitude,
           lat: restaurant.latitude
         }
       end
  end

  def featured
    @restaurants = Restaurant.where(featured: true)
  end

  def tagged
    if params[:tag].present?
      @restaurants = Restaurant.tagged_with(params[:tag])
    else
      @restaurants = Restaurant.all
    end
  end

  def show
    @related_restaurants = @restaurant.find_related_tags
    @markers = [{ lng: @restaurant.longitude, lat: @restaurant.latitude }]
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

  def restaurant_params
    params.require(:restaurant).permit(
      :name,
      :address,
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
      :tag_list,
      images: []
      )
  end
end
