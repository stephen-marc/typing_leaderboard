Rails.application.routes.draw do
  devise_for :users

  # Public scoreboard
  resources :measurements, only: [:index]
  root "measurements#index"

  # Admin area
  namespace :admin do
    resources :measurements # Full CRUD for measurements
  end
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
end
