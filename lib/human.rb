require_relative 'player.rb'
class Human < Player
  def choice
    puts "Choose index: "
    @index = gets.chomp.to_i
    while !@choices[@index - 1].nil?
      puts "Spot already chosen, want to replace? "
      yes_or_no = gets.chomp
      if yes_or_no == "yes"
        break;
      else
        puts "Choose index: "
        @index = gets.chomp.to_i
      end
    end
    puts "Choose colour: "
    puts "Red, Orange, Yellow, Green, Blue, Magenta"
    @colour = gets.chomp
    if @choices[@index - 1].nil?
      @choices[@index - 1] = @colour
    end

    return @index, @colour
  end

  def choices
    return @choices
  end

  def reset
    @choices.clear
  end
end