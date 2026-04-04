# config/routes.rb
Rails.application.routes.draw do

  root "courses#index"

  get "/signup", to: "students#new"
  post "/signup", to: "students#create"

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  resources :courses, only: [:index, :show] do
    resources :reviews, only: [:new, :create]
    resources :enrollments, only: [:create]
  end
  resources :teachers, only: [:index, :show]
  resources :students, only: [:new, :create]

end