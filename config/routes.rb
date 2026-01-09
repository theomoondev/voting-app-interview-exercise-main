Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root to: "home#index"

  resources :users, only: [:index]
  resource :user, only: [] do
    post "/login", to: "users#login"
    get "/logout", to: "users#logout"
  end

  resources :candidates, only: [:create] do
    resources :votes, only: [:create] # nested route for creating votes for a specific candidate
  end

  resource :vote, only: [:index] do
    get "/", to: "votes#index"
    get "/results", to: "votes#results"
  end
end
