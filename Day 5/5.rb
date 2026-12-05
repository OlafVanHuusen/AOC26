require 'aoc_utils'


def main
  commands = AocUtils.read_strings('Day 5/input.txt')
  rules = parse_buttons(commands[0][0])
  print part1(rules)
  #print part2(rules)
end

def part2(rules)
  distnums = Set[0]
  queue = ["0"]
  until queue.empty?
    num = queue.shift
    rules.each do |rule|
      next_num = rule.call(num)
      unless distnums.include?(next_num.to_i) || queue.include?(next_num) || next_num.to_i > 9999
        distnums.add(next_num.to_i)
        queue << next_num
      end
    end
  end
  distnums.sum
end

def part1(rules)
  startingNums = ["3", "7", "9"]
  distnums = Set.new(startingNums.map{|a| a.to_i})
  workingString = ""
  startingNums.each do |num|
    workingString = num
    rules.each do |rule|
      result = rule.call(workingString)
      distnums.add(result.to_i)
      rules.each do |rule2|
        result2 = rule2.call(result)
        distnums.add(result2.to_i)
      end
    end
  end
  distnums.sum
end

def parse_buttons(text)
  text.scan(/\[([^\]]+)\]/).flatten.map do |button|
    case button
    when /\A(\d+)\z/         then digits = $1;      ->(s) { number(s, digits) }
    when /\A\*(\d+)\z/       then factor = $1;      ->(s) { mult(s, factor) }
    when %r{\A/(\d+)\z}      then divisor = $1;     ->(s) { div(s, divisor) }
    when /\A(\d+)->(\d+)\z/  then from, to = $1, $2; ->(s) { replace(s, from, to) }
    when 'oct'               then ->(s) { oct(s) }
    when 'bksp'              then ->(s) { bksp(s) }
    end
  end
end

def oct(numString)
  Integer(numString, 10).to_s(8)
end

def bksp(numString)
  temp = numString[0...-1]
  if temp == ""
    return "0"
  end
  return temp
end

def replace(numString, original, replacement)
  numString.gsub(original, replacement)
end

def mult(numString, multiplier)
  (numString.to_i * multiplier.to_i).to_s
end

def div(numString, div)
  (numString.to_i / div.to_i).to_s
end

def number(numString, num)
  if numString.to_i == 0
    return num
  else
    return numString + num
  end
end

main