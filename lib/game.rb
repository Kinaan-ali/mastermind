# bundle exec ruby main.rb
# ○
# ●
# 
class Game
  require_relative 'display.rb'
  require_relative 'bot.rb'
  require_relative 'human.rb'
  require_relative 'player.rb'
  require 'paint'
  Paint.mode = 256
  RED = '#FF0000'
  ORANGE = '#ff8700'
  YELLOW = '#FFD700'
  GREEN = '#008000'
  BLUE = '#0000FF'
  MAGENTA = '#8B008B'
  ORANGE_RED = '#FF4500'
  WHITE = '#FFFFFF'
  def initialize(code_maker, code_breaker)
    @@counter = 9
    @@guesses = 0
    @codeMaker_type = code_maker
    @codeBreaker_type = code_breaker
    @overall_board = Array.new(10) {Array.new(4)}

  end
    
  def play
    
      assign_roles
      while @@guesses <= 10
        @@spots = 0
        while @@spots < 4
          display = Display.new(@overall_board)
          display.board
          @codeBreaker_choice = @code_breaker.choice
          colour = choose_colour(@codeBreaker_choice[1])
          chosen_index = @codeBreaker_choice[0] - 1
          @overall_board[@@counter][chosen_index] = Paint['●', colour]
          @@spots += 1
        end
        @code_breaker.reset
        p @code_breaker.choices
        @@counter -= 1
      end
  end

  def assign_roles
      if @codeMaker_type == "Human"
        @code_maker = Human.new(0)
      else
        @code_maker = Bot.new(0)
      end
      if @codeBreaker_type == "Human"
        @code_breaker = Human.new(1)
      else
        @code_breaker = Bot.new(1)
      end
  end



  def choose_colour(colour_choice)
    if colour_choice == "red"
      return RED
    elsif colour_choice == "orange"
      return ORANGE
    elsif colour_choice == "yellow"
      return YELLOW
    elsif colour_choice == "green"
      return GREEN
    elsif colour_choice == "blue"
      return BLUE
    elsif colour_choice == "magenta"
      return MAGENTA
    end
  end


end