Rails.application.routes.draw do
  resources :tests
  resources :products

  get "up" => "rails/health#show", as: :rails_health_check

  resources :configurations, only: [] do
    collection do
      get :ios
    end
  end

  root "tests#index"
end
