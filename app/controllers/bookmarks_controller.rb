class BookmarksController < ApplicationController
  def new
    @movies = Movie.all
  end

  def create

  end
end
