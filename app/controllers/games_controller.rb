require "json"
require "open-uri"

class GamesController < ApplicationController
  def new
    chars = ('A'..'Z').to_a
    length = 10
    @letters = Array.new(length) { chars.sample }
  end

  def score
    word = params[:word].downcase
    if fetch(word) && isNotInGrid? == true
      @message = "Congrats"
    elsif isNotInGrid? == false
      @message = "Sorry"
    else
      @message = "Not an english word"
    end
  end

  private

  def fetch(word)
    url = "https://dictionary.lewagon.com/#{word}"
    data = URI.parse(url).read
    response = JSON.parse(data)
    response['found']
  end

  def isNotInGrid?
    word = params[:word].downcase
    letters = params[:letters].downcase.split("")
    new_array = word.split('').map do |letter|
      if letters.include?(letter)
        letters.delete_at(letters.index(letter))
      else
        false
      end
    end
    new_array.include?(false)
  end
end
