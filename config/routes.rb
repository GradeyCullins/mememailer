Rails.application.routes.draw do
  root "pages#home"

  post "/subscribe", to: "subscriptions#create", as: :subscribe
  get "/confirm", to: "confirmations#show", as: :confirm
  get "/unsubscribe", to: "unsubscriptions#show", as: :unsubscribe

  namespace :admin do
    root "dashboard#show"

    resources :subscribers, only: %i[index]
    resources :memes, only: %i[index new create destroy]
    resources :campaigns, only: %i[index new create show] do
      post :send_now, on: :member
      resources :campaign_memes, only: %i[create destroy]
    end
  end
end
