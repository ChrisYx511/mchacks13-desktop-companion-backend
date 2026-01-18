Rails.application.routes.draw do
  resources :users do
    member do
      get "friends"
      delete "friends/:friend_id", to: "users#remove_friend"
      post "status", to: "users#update_status"
    end
    resources :friend_requests, only: [:create, :index, :show] do
      member do
        post "accept", to: "friend_requests#accept"
        post "reject", to: "friend_requests#decline"
      end
    end
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
