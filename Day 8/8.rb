require 'aoc_utils'


def main
  input_lines = AocUtils.read_strings('Day 8/input.txt').flatten
  seed = input_lines[0].split(': ')[1]
  startNum = input_lines[1].split(': ')[1].to_i
  length = input_lines[2].split(': ')[1].to_i
  #print part1(seed, startNum, length)
  print part2(seed, startNum, length)
end

def part2(seed, startNum, length)
  first_step, last_step = midnight(seed.length, startNum, startNum + length)
  blocks = reduce(seed, first_step, last_step)
  blocks_start = seed.length + (first_step - 1) * first_step / 2 + 1   # 1-indexed pos of blocks[0]
  blocks[startNum - blocks_start, length]
end

def reduce(seed, first_step, last_step)
  if last_step * 2 - 1 <= seed.length
    return (first_step..last_step).map { |n| seed[n - 1, n].reverse }.join
  end
  if first_step <= seed.length
    first_step_new, last_step_new = midnight(seed.length, seed.length + 1, last_step + last_step - 1)
    window = seed + reduce(seed, first_step_new, last_step_new)
    window_start = 1
  else
    first_step_new, last_step_new = midnight(seed.length, first_step, last_step + last_step - 1)
    window = reduce(seed, first_step_new, last_step_new)
    window_start = seed.length + (first_step_new - 1) * first_step_new / 2 + 1
  end
  (first_step..last_step).map { |n| window[n - window_start, n].reverse }.join
end

def midnight(seed_length, min_needed_char, max_needed_char)
  minuend = -2 * (max_needed_char - seed_length)
  x1 = (-1 + Math.sqrt(1 - 4 * minuend)) / 2
  x2 = (-1 - Math.sqrt(1 - 4 * minuend)) / 2
  maxX = x1.positive? ? x1.ceil : x2.ceil

  minuend = -2 * (min_needed_char - seed_length)
  x1 = (-1 + Math.sqrt(1 - 4 * minuend)) / 2
  x2 = (-1 - Math.sqrt(1 - 4 * minuend)) / 2
  minX = x1.positive? ? x1.floor : x2.floor

  return [minX, maxX]
end

def part1(seed, startNum, length)
  working_on = seed
  n = 0
  while working_on.length < startNum + length
    n += 1
    working_on += working_on[n - 1, n].reverse
  end
  working_on[startNum - 1, length]
end


main