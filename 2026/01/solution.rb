require '../load_data.rb'
require 'pathname'

class Solution
  def initialize(type = :example, year = 2026, day = 1, filename = './test_input')
    type == :example ? @raw_data = load_example(Pathname.new(filename)) : @raw_data = load_data(day, year)
  end

  def solve
    @solution = []
    @raw_data.map!(&:to_i).tally.max_by(3) {|k, v| v}.map!(&:first).inject(:*)
  end

  def solve2
    @solution = []
    @raw_data.map!(&:to_i).tally.min_by(3) {|k, v| v}.map!(&:first).inject(:*)
  end
end


s = Solution.new
p "[Test]" + s.solve.inspect

s = Solution.new(type=:o)
p "[1: ]"+ s.solve.inspect

s = Solution.new(type=:o)
p "[2: ]"+ s.solve2.inspect
