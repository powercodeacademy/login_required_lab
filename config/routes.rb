Rails.application.routes.draw do
  get '/secrets' => 'secrets#show', as: :secrets
  get '/login' => 'sessions#new'
  post '/login' => 'sessions#create'
  post '/logout' => 'sessions#destroy'
end