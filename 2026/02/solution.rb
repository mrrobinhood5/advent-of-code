require '../load_data.rb'
require 'pathname'

class Solution
  def initialize(type = :example, year = 2026, day = 2, filename = './test_input')
    type == :example ? @raw_data = load_example(Pathname.new(filename)) : @raw_data = load_data(day, year)
  end

  def solve
    @counter = 0
    @position = 0
    @waypoints = %w"r o y g b v"
    @route = @raw_data.first.split("")
    for route in @route
      idx = @waypoints.index route
      idx > @position ? @counter += idx - @position : @counter += @waypoints.size + idx - @position
      @position = idx
    end
    @counter
  end

  def solve2
    @solution = []
    @distance = 0
    @waypoints = %w"r o y g b v"
    @route = @raw_data.first.split("")
    @item = @waypoints.first

    @route.size.times do |_|
      current_position = @waypoints.index(@item)
      all_lengths = @route.map do |r|
        idx = @waypoints.index(r)
        idx > current_position ? idx - current_position : idx + @waypoints.size - current_position
      end
      @distance += all_lengths.max
      best_index = all_lengths.index(all_lengths.max)
      @item = @route[best_index]
      @route.delete_at(best_index)
    end
    @distance

  end
end


s = Solution.new
p "[Test]" + s.solve.inspect

s = Solution.new(type=:o)
p "[1: ]"+ s.solve.inspect

s = Solution.new(type=:o)
p "[2: ]"++ s.solve2.inspect
