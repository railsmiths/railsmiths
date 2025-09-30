# config/routes.rb
Rails.application.routes.draw do
  devise_for :users
  resources :projects do
    member { post :generate }
    resources :specs, only: [:show, :update]
  end
  root "projects#index"
end
