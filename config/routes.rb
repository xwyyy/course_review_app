Rails.application.routes.draw do
  # devise
  devise_for :students

  root "courses#index"

  resources :courses, only: [:index, :show] do
    resources :reviews, only: [:new, :create]
    resources :enrollments, only: [:create]
  end

  resources :teachers, only: [:index, :show]

  namespace :api do
    post 'sign_up' => 'students#sign_up'
    post 'login'   => 'students#login'
    get 'courses'  => 'courses#index'
    get 'courses/:id' => 'courses#show'
    delete 'reviews/:id' => 'reviews#destroy'
  end
end