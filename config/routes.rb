Rails.application.routes.draw do
  root to: 'restaurants#featured'
  get '/tagged', to: "restaurants#tagged", as: :tagged
  get '/profile', to: 'users#profile', as: :profile
  devise_for :users
  put  '/restaurants/:restaurant_id/stars/', to: "stars#update", as: :restaurant_star
  delete  '/restaurants/:restaurant_id/stars/', to: "stars#destroy", as: :restaurant_unstar

  require "sidekiq/web"
  authenticate :user, lambda { |u| u.admin } do
    mount Sidekiq::Web => '/sidekiq'
  end

  resources :restaurants do
    resources :bookings, only: [ :new, :create, :edit, :update, :destroy ]
    collection do
      get 'featured', to: 'restaurants#featured'
    end
  end

  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
