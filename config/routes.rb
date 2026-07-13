Rails.application.routes.draw do
  devise_for :users, controllers: {
    sessions: "users/sessions",
    registrations: "users/registrations",
    passwords: "users/passwords",
    omniauth_callbacks: "users/omniauth_callbacks"
  }

  # OmniAuth failure path
  get "/users/auth/failure", to: "users/omniauth_callbacks#failure", as: :omniauth_failure

  # Main feed
  root "feed#index"

  get "feed", to: "feed#index", as: :feed

  # Stories and nested resources
  resources :stories do
    resources :chapters, module: :stories, only: %i[show new create edit update destroy]
    resource :saved_story, only: %i[create destroy]
    resource :rating, only: [:create]
  end

  # Inline comments are nested under chapters but use an absolute controller path
  # to avoid double-module namespace from the stories/chapters nesting
  resources :stories, only: [] do
    resources :chapters, only: [] do
      resources :inline_comments, controller: "stories/inline_comments", only: %i[create destroy]
    end
  end

  # Follow/unfollow a user
  resources :follows, only: %i[create destroy], param: :followed_id

  get "up" => "rails/health#show", as: :rails_health_check
end
