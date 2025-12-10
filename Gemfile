# source 'https://rubygems.org'

# ruby '2.6.6'
# gem 'rails', '4.2.11'
# gem 'ffi', '1.14.2'

# gem 'sass-rails', '~> 5.0.3'
# gem 'uglifier', '>= 2.7.1'

# gem 'jquery-rails'
# gem 'bigdecimal', '1.3.5'
# gem 'web-console', '~> 2.0'

# # for Heroku deployment - as described in Ap. A of ELLS book
# group :development, :test do
#   gem 'byebug'
#   gem 'database_cleaner'
#   gem 'cucumber-rails', require: false
#   gem 'rspec-rails'
#   gem 'pry'
#   gem 'pry-byebug'

#   # Use sqlite3 as the database for Active Record
#   gem 'sqlite3', '~> 1.3.6'
# end

# group :production do
#   gem 'pg', '~> 0.2'
#   gem 'rails_12factor'
# end

source "https://rubygems.org"

# Rails 7.2 requires Ruby >= 3.1
ruby "3.3.8"

gem "rails", "~> 7.2.0"

# Keep ffi as a dependency (modern versions will be resolved by Bundler)
gem "ffi", "~> 1.16"

# ---- Assets / Frontend ----
# Replace legacy Rails 4 asset gems with modern bundling
gem "cssbundling-rails"
gem "jsbundling-rails"

# Keep jQuery if the app still uses it
gem "jquery-rails", "~> 4.6"

# in main group; simplifies calling TMDb
gem "faraday", "~> 2.0"

gem "puma", "~> 6.0"

group :test do
  gem "rails-controller-testing"
  gem "guard-rspec"
  gem "webmock", "~> 3.18"
end

group :development do
  # web-console is dev-only in modern Rails
  gem "web-console", "~> 4.2"
end

group :development, :test do
  # Modern byebug line for Ruby 3.x
  gem "byebug", "~> 12.0"

  # database_cleaner split into adapters
  gem "database_cleaner-active_record", "~> 2.2"

  gem "cucumber-rails", "~> 4.0", require: false
  gem "rspec-rails", "~> 8.0"

  gem "pry", ">= 0.14.0"
  gem "pry-byebug"

  # Use SQLite locally
  gem "sqlite3", "~> 2.8"
end

group :production do
  # Modern pg line
  gem "pg", "~> 1.5"
end

# Notes:
# - bigdecimal is a default gem with Ruby 3.x; no need to pin.
# - rails_12factor was for old Heroku/Rails 3/4. Remove for Rails 7.
# - sass-rails + uglifier are legacy; replaced by css/js bundling.