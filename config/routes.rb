Rails.application.routes.draw do
  scope "(:locale)", locale: /#{I18n.available_locales.join("|")}/ do
    resource :session, only: %i[new create destroy]
    resources :users, only: %i[new create edit update]
    resources :questions do
      resources :answers, only: %i[create destroy edit update]
    end
    # resources :questions, only: %i[index new edit create update destroy show]
    # get "/questions", to: "questions#index"

    # get "/questions/new", to: "questions#new"

    # get "/questions/:id/edit", to "questions#edit"

    # post "/questions", to: "questions#create"

    root "pages#index"
  end
end
