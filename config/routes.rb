Rails.application.routes.draw do
  devise_for :users, controllers: {
    omniauth_callbacks: "users/omniauth_callbacks",
    registrations: "users/registrations"
  }

  resource :account, controller: "account_deletions", only: :destroy do
    get :delete, on: :member, action: :show, as: :delete
  end

  resource :google_account_link, only: %i[new create]
  resource :user_google_identity, only: :destroy
  resource :google_calendar_authorization, only: :destroy

  get "up" => "rails/health#show", as: :rails_health_check

  match "/404", to: "errors#not_found", via: :all
  match "/422", to: "errors#unprocessable_entity", via: :all
  match "/500", to: "errors#internal_server_error", via: :all

  get "privacy", to: "legal#privacy", as: :privacy_policy
  get "terms", to: "legal#terms", as: :terms_of_service

  get "manifest" => "pwa#manifest", as: :manifest

  get "robots.txt", to: "seo#robots", as: :robots, format: false
  get "sitemap.xml", to: "seo#sitemap", as: :sitemap, format: false

  root "landing#show"

  get "my/invites", to: "my_invites#index", as: :my_invites

  namespace :admin do
    root to: "dashboard#show"
    resource :geography, only: :show, controller: "geography"
    resource :traffic, only: :show, controller: "traffic"
    resource :exports, only: :show, controller: "exports"
  end

  resources :events do
    resources :participants, module: :events, except: [ :show ] do
      member do
        post :send_invite
      end
    end

    resource :draw, module: :events, only: [ :create ]
    resource :draw_reassignment, module: :events, only: [] do
      post :chain_repair
      post :redraw
      post :dismiss
    end
    resources :draw_exclusions, module: :events, only: %i[ index create destroy ]
  end

  get "invites/:token", to: "invites#show", as: :invite
  patch "invites/:token", to: "invites#update", as: :invite_update

  scope "invites/:token", as: :invite do
    resources :wishlist_items, only: %i[ create destroy ], controller: "invite_wishlist_items"
  end
end
