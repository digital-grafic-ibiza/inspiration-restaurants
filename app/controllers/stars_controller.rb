class StarsController < ApplicationController
  before_action :set_restaurant

  def update
    if @restaurant.votes_for.size > 0
      @restaurant.unliked_by current_user
      respond_to do |format|
        format.html { redirect_back fallback_location: root_path }
        format.js # <-- will render `app/views/stars/update.js.erb`
      end
    else
      @restaurant.liked_by current_user
      respond_to do |format|
        format.html { redirect_back fallback_location: root_path }
        format.js # <-- will render `app/views/stars/update.js.erb`
      end
    end
  end

  def destroy
    @restaurant.unliked_by current_user
  end


  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:restaurant_id])
    authorize @restaurant
  end

end
