Rails.application.routes.draw do
  resources :jobs
  
  resources :favorites, only: [:index, :create]
  delete 'favorites', to: 'favorites#destroy'
  
  resources :applications, only: [:index, :create]
  delete 'applications', to: 'applications#destroy'

  # NUEVA RUTA AQUÍ:
  get '/my_job_applications', to: 'applications#index_for_my_jobs'

  namespace :api, defaults: { format: :json } do
    post 'register', to: 'users#create'
    post 'login', to: 'sessions#create'
  end
end