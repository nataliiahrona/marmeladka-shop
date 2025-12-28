Rails.application.routes.draw do
  root "storefront#home"

  resources :products, only: [:index, :show]
  resource :cart, only: [:show] do
    post   "add/:product_id", to: "carts#add", as: :add
    patch  "set/:product_id", to: "carts#set_qty", as: :set_qty
    delete "remove/:product_id", to: "carts#remove", as: :remove
    delete "clear", to: "carts#clear"
  end
  resource :support_requests, only: [] do
    post :create, to: "support_requests#create"
  end
  resources :orders, only: [:new, :create, :show]
  resources :subscriptions, only: [:create]

  resources :support_requests, only: [:create]

  namespace :admin do
    resources :products
    resources :categories
    resources :subscriptions, only: [:index, :show, :update, :destroy]
    resources :support_requests, only: %i[index show update]
  end
end
