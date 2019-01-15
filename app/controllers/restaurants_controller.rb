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
    @restaurants = policy_scope(Restaurant).filter(filtering_params(params)).where(island: params[:island])
    @category = Category.find_by(name: params[:category]) if params[:category].present?
    @restaurants = @category.restaurants.where(island: params[:island]) if @category.present?
    @restaurants = @restaurants.tagged_with(params[:tags], :any => true) if params[:tags].present?
    @restaurants = Restaurant.where.not(latitude: nil, longitude: nil).search_by_name_city_or_island(params[:query]) if params[:query].present?
    markers(@restaurants)
    if @restaurants.present?
      @restaurants
    else
      render :no_results
    end
  end

  def featured
    @restaurants = policy_scope(Restaurant).where(featured: true)
  end

  def tagged
    if params[:tag].present?
      @restaurants = policy_scope(Restaurant).tagged_with(params[:tag])
      markers(@restaurants)
    else
      @restaurants = policy_scope(Restaurant).filter(filtering_params(params)).where(island: params[:island])
    end
  end

  def vote
    @restaurant.liked_by current_user
    respond_to do |format|
      format.html { redirect_to root_path }
      format.js  # <-- will render `app/views/restaurants/vote.js.erb`
    end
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
    authorize @restaurant
  end

  def create
    @restaurant = Restaurant.new(restaurant_params)
    authorize @restaurant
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
    redirect_to root_path
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:id])
    authorize @restaurant
  end

  def markers(restaurants)
    @markers = @restaurants.map do |restaurant|
      {
       lng: restaurant.longitude,
       lat: restaurant.latitude,
       infoWindow: { content: render_to_string(partial: "/restaurants/map_window", locals: { restaurant: restaurant }) },
       id: restaurant.id
      }
    end
  end

  def filtering_params(params)
    params.slice(:price, :municipal, :keyword)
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
      :category_id,
      tag_list: [],
      images: []
      )
  end
end
