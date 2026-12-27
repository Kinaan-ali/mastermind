
class Display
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
  def initialize(board, feedback)
    @overall_board = board
    @feedback = feedback
    # guesses_array is for the indexes of the array thats in the bigger array
    # overall_board[value[guesses_array]] => [[0, 1, 2...], [0, 1, 2...], ...]. value is the variable used in the method 
    @guesses_array = 0
    @@feedback_array = 0
  end
  def board
    @counter = 0
    while true
      @position = @guesses_array + 1
      if @counter == 4
        break
      end
      # it goes in the overall_board array (the big array) prints the first index of the nested array and goes to the next one,
      # loop back 4 times as the index of the nested aray increments
      @overall_board.each_with_index do |value, index| 
        if value[@guesses_array].nil?
          print '| '
          print ' ' + @position.to_s + '  '
        else
          print '| '
          print ' ' + value[@guesses_array] + '  '
        end
      end
      puts ' '
      @guesses_array += 1
      @counter += 1
    end
    60.times do
      print '-'
    end
    puts ' '
    @counter = 0
    2.times do |pair_index|
      i = pair_index * 2
      @feedback.each do |row|
        print "| #{row[i]} #{row[i + 1]} "
      end
      puts " "
    end
  end

  def code_display(code)
    @code = code
    @code.each do |value|
      colour = choose_colour(value)
      puts Paint['●', colour]
    end
  end
end