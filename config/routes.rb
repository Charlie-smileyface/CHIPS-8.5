Rottenpotatoes::Application.routes.draw do
  resources :movies
  match '/search', to: 'movies#search_tmdb', via: [:get, :post], as: 'search_tmdb'
  match '/add_movie', to: 'movies#add_movie', via: :post, as: 'add_movie'
  # map '/' to be a redirect to '/movies'
  root to: redirect('/movies')
end
