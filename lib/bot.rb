require_relative 'player.rb'
class Bot < Player
  COLOURS = ["red", "orange", "yellow", "green", "blue", "magenta"]
  def initialize(id)
    super
    @positions_hash = {}
    @@rounds = 0
    @@position = 0
    @wrong_colours = []
    @maybe_correct_colours = []
    @fixed_colours = []
    @feedback = []
    @game_choices = {}
  end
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
    @feedback = feedback
    p "FEEDBACK"
    
  end

  def choice
    index = 0
    number_of_correct_colours = 0
    p @feedback
    p "past choices"
    p @past_choices
    p @game_choices.keys.last
    @game_choices[@@rounds]
    @maybe_correct_colours.uniq
    @wrong_colours.uniq
    @fixed_colours.uniq
    @past_choices.uniq
    p "start of method: rounds:"
    p @@rounds
    @feedback.each do |value|
      if value == "correct position"
        number_of_correct_colours += 1
      end
    end
    if @feedback.empty? 
      4.times do
        @choices[index] = COLOURS[@@position]
        index += 1
      end
      if @@position > 0
        @wrong_colours << @past_choices.last
      end
    elsif @feedback.include?("correct position") && @@position > 0
      if (@@rounds - @game_choices.keys.last) == 1 && !@past_choices.all?(@past_choices.first)
        @positions_hash[@choices.find_index(@fixed_colours.last)] = @fixed_colours.last
      else
        @fixed_colours << @past_choices.last
        number_of_correct_colours.times do
          @choices[index] = @fixed_colours.last
          index += 1
        end
        (4 - number_of_correct_colours).times do
          @choices[index] = @wrong_colours.last
          index += 1
        end
      end
    elsif @feedback.include?("wrong position") && @@position > 0
      last_position = @game_choices[@@rounds - 1].find_index(@fixed_colours.last)
      colour_index = COLOURS.find_index(@fixed_colours.last) + 1
      colour = COLOURS[colour_index]
      if @wrong_colours.include?(colour)
        colour = COLOURS[colour_index + 1]
      end
      @choices[last_position + 1] = @fixed_colours.last
      @choices[last_position] = colour
      2.times do
        @choices.each_with_index do |value, index|
          if value.nil?
            @choices[index] = @wrong_colours.last
          end
        end
      end
      
    end
  
  ##hash!!!
    if @@rounds > 0
      @game_choices[@@rounds] = @past_choices
    end
    @@position += 1
    @past_choices = @choices.dup
    @@rounds += 1
    p "fixed: "
    p @fixed_colours
    p "position: "
    p @@position
    p "maybe correct: "
    p @maybe_correct_colours
    p "wrong colours: "
    p @wrong_colours
    p "choices: "
    p @game_choices
    p "positions hash: "
    p @positions_hash
  end 
end