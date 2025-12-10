require 'rails_helper'

describe MoviesController, type: :controller do
  describe 'searching TMDb' do
    before :each do
      @fake_results = [double('movie1'), double('movie2')]
    end
    it 'calls the model method that performs TMDb search' do
      search_params = { title: 'hardware', release_year: nil, language: 'all' }
      expect(Movie).to receive(:find_in_tmdb).with(search_params).
        and_return(@fake_results)
      get :search_tmdb, params: { title: 'hardware', language: 'all' }
    end
    it 'displays error message when title is missing' do
      get :search_tmdb, params: { language: 'all' }
      expect(flash[:warning]).to eq("Please fill in all required fields!")
      expect(assigns(:movies)).to eq([])
    end
    it 'displays error message when no movies found' do
      allow(Movie).to receive(:find_in_tmdb).and_return([])
      get :search_tmdb, params: { title: 'nonexistentmovie12345', language: 'all' }
      expect(flash[:warning]).to eq("No movies found with given parameters!")
    end
    describe 'after valid search' do
      before :each do
        allow(Movie).to receive(:find_in_tmdb).and_return(@fake_results)
        get :search_tmdb, params: { title: 'hardware', language: 'all' }
      end
      it 'selects the Search Results template for rendering' do
        expect(response).to render_template('search_tmdb')
      end
      it 'makes the TMDb search results available to that template' do
        expect(assigns(:movies)).to eq(@fake_results)
      end
    end
  end

  describe 'adding movie from TMDb' do
    it 'creates a new movie in the database' do
      expect {
        post :add_movie, params: {
          title: 'Test Movie',
          rating: 'R',
          release_date: '2000-01-01',
          description: 'Test description'
        }
      }.to change(Movie, :count).by(1)
    end

    it 'redirects to search page with success message' do
      post :add_movie, params: {
        title: 'Test Movie',
        rating: 'R',
        release_date: '2000-01-01',
        description: 'Test description'
      }
      expect(response).to redirect_to(search_tmdb_path)
      expect(flash[:notice]).to match(/was successfully added to RottenPotatoes/)
    end

    it 'sets flash notice with movie title' do
      post :add_movie, params: {
        title: 'Test Movie',
        rating: 'R',
        release_date: '2000-01-01',
        description: 'Test description'
      }
      expect(flash[:notice]).to include('Test Movie')
    end
  end
end

