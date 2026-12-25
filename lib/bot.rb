require_relative 'player.rb'
class Bot < Player
  COLOURS = ["red", "orange", "yellow", "green", "blue", "magenta"]
  def make_code
    # select random number, then that random number is the chosen colour from the array by using it as an index, 
    # then use another random number to choose its new index in the code array
    @code = Array.new(4)
    while @code.include?(nil)
      chosen_colour = COLOURS[rand(1..6)]
      # while @code.include?(chosen_colour)
      #   chosen_colour = COLOURS[rand(1..6)]
      # end
      chosen_index = rand(4)
      while !@code[chosen_index].nil?
        chosen_index = rand(4)
      end
      @code[chosen_index] = chosen_colour
    end
  end

  def code
    return @code
  end
end