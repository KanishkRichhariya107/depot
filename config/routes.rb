Rails.application.routes.draw do
  get "admin" => "admin#index"
  get "users/orders", to: "users#orders", as: :users_orders
  get "users/line_items", to: "users#line_items", as: :users_line_items
  resources :users
  resource :session
  resources :passwords, param: :token
  resources :products
  resources :support_requests, only: %i[ index update ]
  resources :categories, only: %i[index]
  # locale is route parameter and paranthesis makes it optional
  scope "(:locale)" do
    resources :line_items, only: [ :create ]
    resources :orders, only: [ :new, :create ]
    resources :carts
    root "store#index", as: "store_index", via: :all
  end
  namespace :admin do
    resources :reports, only: :index
    resources :categories, only: :index
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
