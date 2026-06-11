Rails.application.routes.draw do

  devise_for :users,
             path: '',
             path_names: {
               sign_in: 'login',
               sign_out: 'logout'
             }

  resources :projects do
    resources :tasks, only: [:create]
  end

  resources :tasks, only: [:index]
end