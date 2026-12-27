require_relative 'player.rb'
class Human < Player
  def choice
    @status = 1
    puts "Choose index: "
    @index = gets.chomp.to_i
    puts "Choose colour: "
    puts "Red, Orange, Yellow, Green, Blue, Magenta"
    @colour = gets.chomp
    while !@choices[@index - 1].nil?
      puts "Spot already chosen, want to replace? "
      yes_or_no = gets.chomp
      if yes_or_no == "yes"
        @choices[@index - 1] = @colour
        @status = 0
        break
      else
        puts "Choose index: "
        @index = gets.chomp.to_i
      end
    end
    @choices[@index - 1] = @colour
    return @index, @colour, @status
  end

  def make_code
    @code = Array.new(4)

    puts "Choose for each respective index its respective colour from the following options"
    puts "Red, Orange, Yellow, Green, Blue, Magenta"
    i = 0
    while @code.any?(nil)
      @code_colour = gets.chomp
      if @code[i].nil?
        @code[i] = @code_colour
      end
      i += 1
      p code
    end
    
  end

  def code
    return @code
  end
end