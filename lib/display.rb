class Display
  def initialize(board)
    @overall_board = board
    # turn_array is a counter for the indexes of the arrays that arre within the overall_board array, so the main index
    # overall_board[turn_array] => [0, 1, 2..]. guesses_array is for the indexes of the array thats in the bigger array
    # overall_board[turn_array[guesses_array]] => [[0, 1, 2...], [0, 1, 2...], ...]
    @@turn_array = 0
    @@guesses_array = 0
  end
  def board
    
    @@counter = 0
    while true
      @position = @@guesses_array + 1
      if @@counter == 4
        break
      end
      @overall_board.each_with_index do |value, index| 
        if value[@@guesses_array].nil?
          print '| '
          print ' ' + @position.to_s + '  '
        else
          print '| '
          print ' ' + value[@@guesses_array] + '  '
        end
      end
      puts ' '
      @@guesses_array += 1
      @@counter += 1
    end
    60.times do
      print '-'
    end
    puts ' '
    @@counter = 0
    while true
      if @@counter == 2
        break
      end
      @overall_board.each_with_index do |value, index|
        if (index + 1) % 2 == 0
          print '|'
          print ' ○ ○ '
        else
          print '| ○ ○ '
        end
        
      end
      puts ' '
      @@counter += 1
    end
  end
end