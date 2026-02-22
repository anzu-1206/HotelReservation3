Rails.application.routes.draw do

  root :to => "rooms#index"

  get "users/index", to: "users#index"
  get "users/new", to: "users#new"
  get "users/show/:id", to: "users#show", as: :users_show
  get "users/edit/:id", to: "users#edit", as: :users_edit
  patch "users/:id", to: "users#update"
  delete "users/:id", to: "users#destroy"
  get "users/account_setting", to: "users#account_setting"

  get "rooms/index", to: "rooms#index"
  get "rooms/new", to: "rooms#new"
  get "rooms/show/:id", to: "rooms#show", as: :rooms_show
  get "rooms/edit/:id", to: "rooms#edit", as: :rooms_edit
  patch "rooms/:id", to: "rooms#update"
  delete "rooms/:id", to: "rooms#destroy"
  get "rooms/search_for", to: "rooms#search_for"
  get "rooms/rooms", to: "rooms#rooms", as: "rooms_rooms"

  get "reservations/index", to: "reservations#index"
  get "reservations/new", to: "reservations#new"
  get "reservations/show/:id", to: "reservations#show", as: :reservations_show
  get "reservations/edit/:id", to: "reservations#edit", as: :reservations_edit
  post "reservations", to: "reservations#create"
  patch "reservations/:id", to: "reservations#update"
  patch "reservations/:id", to: "reservations#update"
  delete "reservations/:id", to: "reservations#destroy"
  post "reservations", to: "reservations#confirm"

  devise_for :users, controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations'
  }
  devise_for :admins, controllers: {
  registrations: 'admins/registrations'
}

devise_scope :user do
  get 'users/edit_account', to: 'users/registrations#edit_account', as: :edit_account_user_registration
  get 'users/edit_profile', to: 'users/registrations#edit_profile', as: :edit_profile_user_registration
end

  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
  resources :reservations do
    collection do
      post 'confirm'
    end
  end

  resources :rooms do
    collection do
      get "search_for"
    end
  end

  resources :users
end
