
class Player
  require_relative 'game.rb'
  include ChooseColour
  RED = '#FF0000'
  ORANGE = '#ff8700'
  YELLOW = '#FFD700'
  GREEN = '#008000'
  BLUE = '#0000FF'
  MAGENTA = '#8B008B'
  ORANGE_RED = '#FF4500'
  WHITE = '#FFFFFF'
  def initialize(id)
    @id = id
    @choices = Array.new(4)
    @past_choices = []
  end
  
  def id
    return @id
  end

  def choices
    return @choices
  end

  def reset
    @choices.clear
  end
  
end