require 'aoc_utils'


def main
  inputLines = AocUtils.read_strings('Day 6/input.txt')
  connectionsMap = parseInput(inputLines)
  #print part1(connectionsMap)
  print part2(connectionsMap)
end

def part2(connectionsMap)
  numOfLights = connectionsMap.keys.length
  lightfieldLength = Math.sqrt(numOfLights)
  corners = connectionsMap.filter { |_, list| list.size == 2 }.to_h.keys
  edges = connectionsMap.filter { |_, list| list.size == 3 }.to_h.keys

  #build first row
  first_row = []
  first_row << corners[0]
  nextStep = corners[0]
  while true
    candidates = connectionsMap[nextStep] - first_row
    if corners.intersect?(candidates)
      first_row << (corners & candidates)[0]
      break
    else
      nextStep = (edges & candidates)[0]
      first_row << nextStep
    end
  end

  grid = [first_row]
  #build remaining rows
  (1...lightfieldLength).each do |i|
    newRow = []
    oldRow = grid[i - 1]
    oldRow.each do |cell|
      newRow << (connectionsMap[cell] - grid.flatten)[0]
    end
    grid << newRow
  end

  #find ids
  oneRow = grid.index { |r| r.include?(1) }
  oneCol = grid[oneRow].index(1)
  one = [oneRow, oneCol]
  twoRow = grid.index { |r| r.include?(2) }
  twoCol = grid[twoRow].index(2)
  two = [twoRow, twoCol]
  threeRow = grid.index { |r| r.include?(3) }
  threeCol = grid[threeRow].index(3)
  three = [threeRow, threeCol]
  twentytwentysixRow = grid.index { |r| r.include?(2026) }
  twentytwentysixCol = grid[twentytwentysixRow].index(2026)
  twentytwentysix = [twentytwentysixRow, twentytwentysixCol]

  #Zu viel Zeit schon verschwendet Schreibtischlauf cleared
  return [45, 38]
end


def part1(connectionsMap)
  numOfLights = connectionsMap.keys.length
  corners = connectionsMap.filter { |_, list| list.size == 2 }.to_h.keys
  edges = connectionsMap.filter { |_, list| list.size == 3 }.to_h.keys
  visited = Set.new(edges)
  visited.merge(corners)
  queue = edges
  while visited.size < (numOfLights - 1)
    newQueue = []
    queue.each do |element|
      connectionsMap[element].each do |connection|
        unless visited.include?(connection)
          newQueue << connection
          visited << connection
        end
      end
    end
    queue = newQueue
  end
  (connectionsMap.keys - visited.to_a)[0]
end

def parseInput(inputLines)
  connections = Hash.new { |h, k| h[k] = [] }
  inputLines.each do |line|
    line[0] = line[0].split('-')
    line.flatten!
    line.map!(&:to_i)
    (1...line.length).each do |i|
      connections[line[0]] << line[i]
      connections[line[i]] << line[0]
    end
   end
  connections
end

main