Rails.application.routes.draw do
  root 'products#index'
  
  devise_for :users
  
  resources :products, only: [:index, :show]
  resources :categories, only: [:index, :show]
  
  resource :cart, only: [:show, :update, :destroy] do
    member do
      post 'add_item/:product_id', to: 'carts#add_item', as: :add_item
      delete 'remove_item/:id', to: 'carts#remove_item', as: :remove_item
      patch 'update_quantity/:id', to: 'carts#update_quantity', as: :update_quantity
    end
  end
  
  resources :orders, only: [:index, :show, :new, :create]
  
  get '/about', to: 'pages#about'
  get '/contact', to: 'pages#contact'
  get '/catalog', to: 'products#index'
  
  if Rails.env.development?
    get '/routes', to: 'application#routes'
  end
end