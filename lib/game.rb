# bundle exec ruby main.rb
# ○
# ●
# 
module ChooseColour
  RED = '#FF0000'
  ORANGE = '#ff8700'
  YELLOW = '#FFD700'
  GREEN = '#008000'
  BLUE = '#0000FF'
  MAGENTA = '#8B008B'
  ORANGE_RED = '#FF4500'
  WHITE = '#FFFFFF'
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
class Game
  require_relative 'display.rb'
  require_relative 'bot.rb'
  require_relative 'human.rb'
  require_relative 'player.rb'
  require 'paint'
  include ChooseColour
  Paint.mode = 256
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
    # changed guesses from 10 to 4only for testing
    while @@guesses < 4
      @@spots = 0
      # seperate code for human player and code for bot
      if @code_breaker.class.name == "Human"
        while @@spots < 4
          p @@code
          display = Display.new(@overall_board, @feedback)
          display.board
          @codeBreaker_choice = @code_breaker.choice
          colour = choose_colour(@codeBreaker_choice[1])
          chosen_index = @codeBreaker_choice[0] - 1
          @overall_board[@@counter][chosen_index] = Paint['●', colour]
          @@spots += 1
          if @codeBreaker_choice[2] == 0
            @@spots -= 1
          end
        end
      else
        display = Display.new(@overall_board, @feedback)
        display.board
        @code_breaker.choice
        @bot_choices = @code_breaker.choices
        p "round choices: "
        p @bot_choices
        @bot_choices.each_with_index do |value, index|
          @overall_board[@@counter][index] = Paint['●', value]
        end
      end
      won = give_feedback(@code_breaker.choices, @feedback[@@counter])
      if won[0] == 1
        display = Display.new(@overall_board, @feedback)
        display.board
        puts "You guessed correctly!"
        display.code_display(@@code)
        break
      end
      if @code_breaker.class.name == "Bot"
        @code_breaker.recieve_feedback(won[1])
      end
      @code_breaker.reset
      @@counter -= 1
      @@guesses += 1
    end
    if @@guesses == 4
      display = Display.new(@overall_board, @feedback)
      display.board
      puts "Ran out of guesses."
      puts "The correct sequence was: "
      display.code_display(@@code)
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


  def give_feedback(choices, feedback)
    code_copy = @@code.dup
    choices_copy = choices.dup
    result = []
    @feedback_arr = []
    won = 0
    choices_copy.each_with_index do |colour, index|
      if !colour.nil? && colour == code_copy[index]
        result.push(Paint['●', RED])
        @feedback_arr.push("correct position")
        code_copy[index] = nil
        choices_copy[index] = nil
      end
    end
    choices_copy.each_with_index do |colour, index1|
      if !colour.nil? && code_copy.include?(colour)
        result.push(Paint['●', WHITE])
        @feedback_arr.push("wrong position")
        index = code_copy.find_index(colour)
        choices_copy[index1] = nil
        code_copy[index] = nil
      end
    end
    result.each_with_index do |peg, index| 
      feedback[index] = peg
    end
    if result.all?(Paint['●', RED]) && result.length == 4
      won = 1
    end
    result.clear
    return won, @feedback_arr
  end



end