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
    @feedback = Array.new(10) {Array.new(4, '○')}
  end
    
  def play
    assign_roles
    @code_maker.make_code
    @@code = @code_maker.code
    while @@guesses <= 10
      @@spots = 0
      while @@spots < 4
        display = Display.new(@overall_board, @feedback)
        display.board
        p @code_maker.code
        @codeBreaker_choice = @code_breaker.choice
        colour = choose_colour(@codeBreaker_choice[1])
        chosen_index = @codeBreaker_choice[0] - 1
        @overall_board[@@counter][chosen_index] = Paint['●', colour]
        @@spots += 1
        
      end
      give_feedback(@code_breaker.choices, @feedback[@@counter])
      @code_breaker.reset
      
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

  def give_feedback(choices, feedback)
    code_copy = @@code.dup
    choices_copy = choices.dup
    result = []
    choices_copy.each_with_index do |colour, index|
      if code_copy[index] == colour
        result.push(Paint['●', RED])
        code_copy[index] = nil
        choices_copy[index] = nil
      end
    end

    choices_copy.each_with_index do |colour, index|
      if !colour.nil?
        code_copy.each_with_index do |code_colour, code_index|
          if colour == code_colour && !code_colour.nil?
            result.push(Paint['●', WHITE])
            code_copy[code_index] = nil
            break
          end
        end
      end
    end

    result.each_with_index {|peg, index| feedback[index] = peg}

  end


end