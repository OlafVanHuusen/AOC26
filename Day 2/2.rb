require 'aoc_utils'


def main
  input = AocUtils.read_chars('Day 2/input.txt').flatten.map(&:to_sym)
  map = {r: 0, o: 1, y: 2, g: 3, b: 4, v: 5}
  input_nums = input.map { |a| map[a] }
  print input_nums.each_cons(2).reduce((input_nums[0] - 1) % 6 + 1) { |distance, (a, b)| distance + ((b - a - 1) % 6 + 1) }
end


main