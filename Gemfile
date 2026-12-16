# frozen_string_literal: true

source 'https://rubygems.org'

gem 'jekyll', '~> 4.4.1'
gem 'minima', '~> 2.5'

group :jekyll_plugins do
  gem 'jekyll-feed', '~> 0.12'
  gem 'jekyll-seo-tag', '>= 2.8'
end

platforms :mingw, :x64_mingw, :mswin, :jruby do
  gem 'tzinfo', '>= 1', '< 3'
  gem 'tzinfo-data'
end

gem 'http_parser.rb', '~> 0.6.0', platforms: [:jruby]
gem 'wdm', '~> 0.1', platforms: %i[mingw x64_mingw mswin]

gem 'rubocop', '>= 1.93', group: :development
