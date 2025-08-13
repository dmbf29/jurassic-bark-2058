Rails.application.routes.draw do
  resources :parks, only: [:show] do
    resources :dinosaurs, only: [:new, :create]
  end
  resources :dinosaurs, only: [:destroy]
end

# As a user I can see one parks's dinosaurs
# get '/parks/1', to: 'parks#show'

# As a user I can add a dinosaur to a park
# get 'parks/:park_id/dinosaurs/new', to: 'dinosaurs#new'
# post 'parks/:park_id/dinosaurs', to: 'dinosaurs#create'

# As a user I can remove a dinosaur
# delete '/dinosaurs/1', to: 'dinosaurs#destroy'
