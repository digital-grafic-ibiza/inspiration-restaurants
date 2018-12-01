Rails.application.routes.draw do
  root to: 'restaurants#index'
  get '/tagged', to: "restaurants#tagged", as: :tagged
  devise_for :users

  resources :restaurants do
    collection do
      get 'featured', to: 'restaurants#featured'
    end
  end
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
