Rails.application.routes.draw do
  root 'home#index'
  
  resources :amiibos, only: [:index, :show] do
    collection do
      post :search
    end
  end
  
  resources :game_series, only: [:index, :show]
  resources :characters, only: [:index, :show]
end