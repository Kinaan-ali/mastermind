# bundle exec ruby main.rb
require_relative 'lib/game.rb'
puts "Do you want to be the guesser or maker? (g for guesser, m for maker)"
print ": "
choice = gets.chomp
if choice == "g"
  game = Game.new("Computer", "Human")
else
  game = Game.new("Human", "Computer")
end

game.play

