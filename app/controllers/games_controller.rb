require "json"
require "open-uri"

class GamesController < ApplicationController
  def new
    @letters = ("a".."z").to_a.sample(10)
  end

  def score
    # word_matches_grid = params[:word].chars.each do |letter|
    #   @letters.include?(letter)
    # end
    @grid = params[:letters].chars
    matches_grid = params[:word].downcase.chars.all? do |letter|
      @grid.include?(letter)
    end

    if !matches_grid
      @message = "Your word cannot be built from the grid letters."
    else
      url = "https://dictionary.lewagon.com/#{params[:word]}"
      serialized = URI.parse(url).read
      @result = JSON.parse(serialized)
      @message = @result["found"] == true ? "Congratulations \"#{params[:word]}\" is a valid word!" : "Sorry it doesn't exist."
    end
  end
end
