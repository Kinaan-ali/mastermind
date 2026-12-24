# bundle exec ruby main.rb
# blue, magenta, green, yellow, light_red, orange
# red #FF0000, orange #ff8700, yellow #FFD700, green #008000, blue #0000FF, magenta #8B008B
# ○
# ●
require_relative 'lib/game.rb'
game = Game.new("Human", "Human")
game.play

