Rails.application.routes.draw do
  devise_for :users
  #grade resources  here 
  resources :grades
 # Root path setup:
  authenticated :user do
    # If the user is logged in, show the grades index page
    root to: "grades#index", as: :authenticated_root
  end

  # If the user is NOT logged in, redirect them to the sign-in page
  root to: redirect('/users/sign_in')
end
