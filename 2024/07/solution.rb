require '../load_data.rb'
require 'minitest/autorun'
require 'pathname'

$year = 2024
$day = 7
$test_file = './test_input.txt'

class Solution
  def initialize(type = :example, year = $year, day = $day, filename = $test_file)
    @raw_data = if type == :example
                  load_example(Pathname.new(filename))
                else
                  load_data(day, year)
                end
  end
  def mul(a, b)
    a * b
  end
  def add(a, b)
    a + b
  end
  def solution1
    lines = @raw_data.map {|line| line.split(":")}
    results = lines.map {|a, _| a.strip.to_i}
    equations = lines.map {|_, a| a.split(" ").map(&:to_i)}
    data = results.zip(equations)
    puts data.inspect
  end

  def solution2
  end

end

class ExamplesTest < Minitest::Test
  def setup
    @solution = Solution.new(:example, $year, $day)
    @solution2 = Solution.new(:example, $year, $day)
  end

  def test_solution_1_example
    assert_equal 3749, @solution.solution1
  end

  def test_solution_2_example
    assert_equal 123, @solution2.solution2
  end
end

# solution = Solution.new(:real, $year, $day)
# puts solution.solution1.inspect
# puts solution.solution2.inspect
