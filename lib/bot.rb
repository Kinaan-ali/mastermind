require_relative 'player.rb'
class Bot < Player
  COLOURS = ["red", "orange", "yellow", "green", "blue", "magenta"]
  def initialize(id)
    super
    @candidates = COLOURS.repeated_permutation(4).to_a
    @@rounds = 0
    @feedback = []
  end
  def make_code
    @code = @candidates.sample.dup
  end

  def code
    return @code
  end

  def recieve_feedback(feedback)
    @feedback = feedback
  end

  def choice
    @choices = Array.new(4)
    @round_code = []
    index = 0
    colour_index = 0
    if @@rounds < 1
      2.times do
        @choices[index] = COLOURS[colour_index]
        index += 1
      end
      colour_index += 1
      2.times do
        @choices[index] = COLOURS[colour_index]
        index += 1
      end
    end
    unless @feedback.nil? || @feedback.empty?
      @candidates.reject! do |value|
          code_copy = value.dup
          choices_copy = @past_choices.dup
          @round_feedback = []
          choices_copy.each_with_index do |colour, index|
            if !colour.nil? && colour == code_copy[index]
              @round_feedback.push("correct position")
              code_copy[index] = nil
              choices_copy[index] = nil
            end
          end
          choices_copy.each_with_index do |colour, index1|
            if !colour.nil? && code_copy.include?(colour)
              @round_feedback.push("wrong position")
              index = code_copy.find_index(colour)
              choices_copy[index1] = nil
              code_copy[index] = nil
            end
          end
          @round_feedback.sort != @feedback.sort
      end
    end
    if @@rounds > 0
      if !@candidates.empty?
        @choices = @candidates.sample.dup
      end
    end
    @past_choices = @choices.dup
    @@rounds += 1
  end 
end