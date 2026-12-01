require 'aoc_utils'


def main
  input = AocUtils.read_ints('Day 1/input.txt').flatten
  File.write('Day 1/input.mcfunction', "data modify storage aoc:input numbers set value [")
  input.each do |number|
    File.write('Day 1/input.mcfunction',number.to_s + ",", mode: "a")
  end
  File.truncate('Day 1/input.mcfunction', File.size('Day 1/input.mcfunction') - 1)
  File.write('Day 1/input.mcfunction', "]", mode: "a")
end


main