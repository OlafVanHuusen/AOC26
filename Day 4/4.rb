require 'aoc_utils'


def main
  barcodes = AocUtils.read_chars('Day 4/input.txt')
  #part1(barcodes)
  part2(barcodes)
end

def part2(barcodes)
  print check_smallest_legal_stepsize(barcodes.flatten)
end

def part1(barcodes)
  sum = 0
  barcodes.each do |a|
    sum += check_smallest_legal_stepsize(a)
  end
  print sum
end

def check_smallest_legal_stepsize(barcode)
  (1...barcode.size).each do |i|
    slices = barcode.each_slice(i).to_a
    works = true
    (0...slices[0].length).each do |j|
      if (slices.map { |s| s[j] }.uniq - ["?"] - [nil]).size > 1
        works = false
        break
      end
    end
    if works
      return i
    end
  end
  return barcode.size
end

main