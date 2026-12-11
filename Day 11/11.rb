require 'aoc_utils'


def main
  input_lines = AocUtils.read_strings('Day 11/input.txt').flatten
  #print part1(input_lines)
  print part2(input_lines)
end

def part2(input_lines)
  input_lines.reverse!
  acc = [[2026, 2026]]
  count = 0
  input_lines.each do |line|
    count = count + 1
    acc = run_instruction_backwards(line, acc)
    print "line " + count.to_s + " from " + input_lines.length.to_s + "\n"
    print "acc size: " + acc.length.to_s + "\n"
  end
  acc.sum { |range_start, range_end| range_end - range_start + 1}
end

def run_instruction_backwards(line, acc)
  if line.include?('>')
    acc_new = []
    bigger_than = line[/-?\d+(?=\D*\z)/].to_i
    acc_new.concat(cut_ranges(acc, -Float::INFINITY, bigger_than))
    if line.include?('+')
      add = line[/-?\d+/].to_i
      acc_new.concat(cut_ranges(acc.map { |s, e| [s - add, e - add] }, bigger_than + 1, Float::INFINITY))
      return merge(acc_new)
    end
    if line.include?('-')
      sub = line[/-?\d+/].to_i
      acc_new.concat(cut_ranges(acc.map { |s, e| [sub - e, sub - s] }, bigger_than + 1, Float::INFINITY))
    end
    return merge(acc_new)
  end

  if line.include?('<')
    acc_new = []
    smaller_than = line[/-?\d+(?=\D*\z)/].to_i
    acc_new.concat(cut_ranges(acc, smaller_than, Float::INFINITY))
    if line.include?('+')
      add = line[/-?\d+/].to_i
      acc_new.concat(cut_ranges(acc.map { |s, e| [s - add, e - add] }, -Float::INFINITY, smaller_than - 1))
      return merge(acc_new)
    end
    if line.include?('-')
      sub = line[/-?\d+/].to_i
      acc_new.concat(cut_ranges(acc.map { |s, e| [sub - e, sub - s] }, -Float::INFINITY, smaller_than - 1))
    end
    return merge(acc_new)
  end

  if line.include?('+')
    add = line[/-?\d+/].to_i
    return acc.map { |s, e| [s - add, e - add] }
  end

  if line.include?('-')
    sub = line[/-?\d+/].to_i
    return acc.map { |s, e| [sub - e, sub - s] }
  end
  acc
end

def cut_ranges(ranges, min, max)
  ranges.map { |range| cut_range(range, min, max) }.filter { |s, e| s <= e }
end

def cut_range(range, min, max)
  [[range[0], min].max, [range[1], max].min]
end

def merge(ranges)
  merged = []
  ranges.sort.each do |start, range_end|
    if merged.any? && start <= merged[-1][1] + 1
      merged[-1][1] = [merged[-1][1], range_end].max
    else
      merged << [start, range_end]
    end
  end
  merged
end

def part1(input_lines)
  acc = 506
  input_lines.each do |line|
    acc = run_instruction(line, acc)
  end
  acc
end

def run_instruction(line, acc)
  if line.include?('>')
    bigger_than = line[/-?\d+(?=\D*\z)/].to_i
    unless acc > bigger_than
      return acc
    end
  end

  if line.include?('<')
    smaller_than = line[/-?\d+(?=\D*\z)/].to_i
    unless acc < smaller_than
      return acc
    end
  end

  if line.include?('+')
    add = line[/-?\d+/].to_i
    return acc + add
  end

  if line.include?('-')
    sub = line[/-?\d+/].to_i
    return sub - acc
  end

  return acc
end

main