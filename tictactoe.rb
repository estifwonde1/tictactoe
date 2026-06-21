# frozen_string_literal: true

module Rules
  def basic(spots)
    puts " #{spots[0]} | #{spots[1]} | #{spots[2]}"
    puts '___|___|___'
    puts " #{spots[3]} | #{spots[4]} | #{spots[5]}"
    puts '___|___|___'
    puts " #{spots[6]} | #{spots[7]} | #{spots[8]}"
  end

  def win?(spots, mark)
    wins = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8],
      [0, 3, 6], [2, 4, 7], [3, 5, 8],
      [0, 4, 8], [2, 4, 6]
    ]
    wins.any? { |a, b, c| spots[a] == mark && spots[b] == mark && spots[c] == mark }
  end
end

class Tictac
  attr_accessor :x, :o, :board

  def initialize(x, o)
    @x = x
    @o = o
    @board = [' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ']
  end
  include Rules
  def make_move
    loop do
      puts "#{@x}, choose postion from [0,8]"
      choice = gets.chomp.to_i
      if choice.negative? || choice > 8
        puts 'invalid spot, try again'
      elsif @board[choice] != ' '
        puts 'Spot already taken, try again'
      else
        @board[choice] = 'X'
        break
      end
    end
  end

  def another
    loop do
      puts "#{@o}, choose postion from [0,8]"
      choice = gets.chomp.to_i
      if choice.negative? || choice > 8
        puts 'invalid spot, try again'
      elsif @board[choice] != ' '
        puts 'Spot already taken, try again'
      else
        @board[choice] = 'O'
        break
      end
    end
  end
end
game = Tictac.new('alice', 'bob')
loop do
  game.basic(game.board)
  game.make_move
  game.basic(game.board)
  if game.win?(game.board, 'X')
    puts 'X is winner'
    game.basic(game.board)
    break
  end

  game.another
  game.basic(game.board)
  next unless game.win?(game.board, 'O')

  puts 'O is winner'
  game.basic(game.board)
  break
end
