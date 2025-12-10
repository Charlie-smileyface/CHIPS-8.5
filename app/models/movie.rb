require 'ostruct'

class Movie < ApplicationRecord
  def self.all_ratings
    %w[G PG PG-13 R]
  end

  def self.with_ratings(ratings, sort_by)
    if ratings.nil?
      all.order sort_by
    else
      where(rating: ratings.map(&:upcase)).order sort_by
    end
  end

  def self.find_in_tmdb(search_params, api_key = '9d9c894fdcbeb32f1d1b2ae2d8427402')
    base_url = 'https://api.themoviedb.org/3/search/movie'
    query_params = { api_key: api_key }
    
    query_params[:query] = search_params[:title] if search_params[:title].present?
    query_params[:year] = search_params[:release_year] if search_params[:release_year].present?
    query_params[:language] = search_params[:language] if search_params[:language].present? && search_params[:language] != 'all'
    
    uri = URI(base_url)
    uri.query = URI.encode_www_form(query_params)
    
    response = Faraday.get(uri.to_s)
    return [] unless response.status == 200
    
    json_response = JSON.parse(response.body)
    results = json_response['results'] || []
    
    # Convert TMDb results to movie-like objects (not saved to database)
    results.map do |tmdb_movie|
      OpenStruct.new(
        tmdb_id: tmdb_movie['id'],
        title: tmdb_movie['title'],
        release_date: tmdb_movie['release_date'],
        rating: 'R', # TMDb doesn't provide MPAA ratings in search results
        description: tmdb_movie['overview']
      )
    end
  end
end
