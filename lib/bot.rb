require_relative 'player.rb'
class Bot < Player
  COLOURS = ["red", "orange", "yellow", "green", "blue", "magenta"]
  @@rounds = 0
  @@pegs_chosen = 0
  @@feedback = []
  @@game_choices = []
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

  def recieve_feedback(feedback)
    @@feedback = feedback
    p "FEEDBACK"
    p @@feedback
  end

  def choice
    @wrong_colours = []
    @maybe_correct_colours = []
    @maybe_correct_colours.uniq
    @wrong_colours.uniq
    @@game_choices.uniq
    if @@rounds < 1
      2.times do
        @choices[@@pegs_chosen] = COLOURS[0]
        @@game_choices << COLOURS[0]
        @@pegs_chosen += 1
      end
      2.times do
        @choices[@@pegs_chosen] = COLOURS[3]
        @@game_choices << COLOURS[3]
        @@pegs_chosen += 1
      end
      @@pegs_chosen = 0
      @@rounds += 1
    end
    if @@feedback.include?("correct position")
      @maybe_correct_colours << @@game_choices[0]
      @maybe_correct_colours << @@game_choices[1]
      placement_colour = COLOURS[rand(1..6)]
      while @maybe_correct_colours.include?(placement_colour)
        placement_colour = COLOURS[rand(1..6)]
      end
      @choices[2] = @maybe_correct_colours[0]
      @choices[3] = @maybe_correct_colours[0]
      @choices[0] = placement_colour
      @choices[1] = placement_colour
    elsif @@feedback.include?("wrong position")
      @maybe_correct_colours << @@game_choices[0]
      @maybe_correct_colours << @@game_choices[1]
      if @wrong_colours.empty?
        placement_colour = COLOURS[rand(1..6)]
        while @maybe_correct_colours.include?(placement_colour)
          placement_colour = COLOURS[rand(1..6)]
        end
      else
        placement_colour = @wrong_colours[0]
      end
      @choices[0] = @maybe_correct_colours[0]
      @choices[1] = @maybe_correct_colours[0]
      @choices[2] = placement_colour
      @choices[3] = placement_colour
    else
      @wrong_colours << @@game_choices[0]
      @wrong_colours << @@game_choices[1]
      
    end
    p "maybe correct: "
    p @maybe_correct_colours
    p "wrong colours: "
    p @wrong_colours
    p "choices: "
    p @@game_choices
  end




  
end