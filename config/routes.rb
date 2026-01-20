Rails.application.routes.draw do
  root "users#index"

  resources :users do
    member do
      get  :verify_email
      post :confirm_email
    end
  end
end
