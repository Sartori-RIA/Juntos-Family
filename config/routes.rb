Rails.application.routes.draw do
  devise_for :users

  get "up" => "rails/health#show", as: :rails_health_check

  root "home#show"

  resources :events do
    resources :participants, module: :events, except: [ :show ] do
      member do
        post :send_invite
      end
    end

    resource :draw, module: :events, only: [ :create ]
    resources :draw_exclusions, module: :events, only: %i[ index create destroy ]
  end

  get "invites/:token", to: "invites#show", as: :invite
  patch "invites/:token", to: "invites#update", as: :invite_update

  scope "invites/:token", as: :invite do
    resources :wishlist_items, only: %i[ create destroy ], controller: "invite_wishlist_items"
  end
end
