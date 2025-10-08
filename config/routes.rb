Rails.application.routes.draw do
  devise_for :librarians, controllers: {
    sessions: 'librarians/sessions',
    passwords: 'librarians/passwords'
   
  }

  devise_scope :librarian do
    get 'librarians/password_change', to: 'librarians/sessions#password_change', as: 'edit_librarian_password_change'
    patch 'librarians/password_change', to: 'librarians/sessions#password_update', as: 'librarian_password_change'
  end
  root to: 'dashboard#index'

  get 'dashboard', to: 'dashboard#index'

  resources :categories, except: [:show] do
    member do 
      get :confirm_destroy
    end
  end

  resources :books do
    member do 
      get :confirm_destroy
    end
  end

  resources :library_users do
    member do
      get :confirm_destroy
    end
  end

  resources :loans, except: [:edit, :update] do
    member do
      patch :return 
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check

end
