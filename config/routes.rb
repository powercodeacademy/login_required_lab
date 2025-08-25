Rails.application.routes.draw do
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
  resource :secrets, only: [:show]
  resources :sessions, only: %i[new show create]
  post '/sessions/destroy', to: 'sessions#destroy'
end
