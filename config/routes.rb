Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token

  root "products#index"

  get "home", to: "home#index"

  resources :products do
    member do
      delete :remove_featured_image
    end
    
    resources :subscribers, only: [:create]
  end

end