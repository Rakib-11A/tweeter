Rails.application.routes.draw do
  get "retweets/create"
  get "likes/create"
  get "like/create"
  resources :tweets do
    resources :likes, only: :create
    resources :retweets
  end
  root 'tweets#index'
end
