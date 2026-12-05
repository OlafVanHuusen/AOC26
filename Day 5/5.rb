require 'aoc_utils'


def main
  commands = AocUtils.read_strings('Day 5/testinput.txt')[0][0].split
  #print replace("1", '1', '9')
  #print part1()
  print part2()
end

def part2()
  startingNums = ["3", "7", "9"]
  replaces = {'1' => '9', '2' => '9'}
  divs = ['2']
  mults = ['8', '9']
  rules = [(->(numString) {replace(numString,'1', '9')}), (->(numString) {replace(numString,'0', '9')}),
           (->(numString) {div(numString, '2')}), (->(numString) {mult(numString, '8')}), (->(numString) {mult(numString, '9')}),
           (->(numString) {oct(numString)}), (->(numString) {bksp(numString)}), (->(numString) {number(numString, '3')}), (->(numString) {number(numString, '7')})]
  oct_present = true
  bksp_present = true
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

def part1()
  startingNums = ["3", "7", "9"]
  replaces = {'1' => '9', '2' => '9'}
  divs = ['2']
  mults = ['8', '9']
  rules = [(->(numString) {replace(numString,'1', '9')}), (->(numString) {replace(numString,'0', '9')}),
           (->(numString) {div(numString, '2')}), (->(numString) {mult(numString, '8')}), (->(numString) {mult(numString, '9')}),
          (->(numString) {oct(numString)}), (->(numString) {bksp(numString)}), (->(numString) {number(numString, '3')}), (->(numString) {number(numString, '7')})]
  oct_present = true
  bksp_present = true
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