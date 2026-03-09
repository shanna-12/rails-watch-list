class Movie < ApplicationRecord
  TMDB_IMAGE_BASE_URL = "https://image.tmdb.org/t/p/w500".freeze

  has_many :bookmarks, dependent: :destroy
  validates :title, presence: true, uniqueness: true
  validates :overview, presence: true

  def display_poster_url
    normalized_url = poster_url.to_s.strip
    return if normalized_url.blank?

    return normalized_url if normalized_url.start_with?("http://", "https://")
    return "#{TMDB_IMAGE_BASE_URL}#{normalized_url}" if normalized_url.start_with?("/")

    nil
  end
end
