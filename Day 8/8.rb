require 'aoc_utils'


def main
  input_lines = AocUtils.read_strings('Day 8/testinput.txt').flatten
  seed = input_lines[0].split(': ')[1]
  startNum = input_lines[1].split(': ')[1].to_i
  length = input_lines[2].split(': ')[1].to_i
  print part1(seed, startNum, length)
end

def part1(seed, startNum, length)
  working_on = seed
  n = 0
  while working_on.length < startNum + length
    n = n + 1
    working_on = working_on + working_on[n - 1, n].reverse
  end
  working_on[startNum - 1, length]
end


main