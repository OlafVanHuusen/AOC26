require 'aoc_utils'


def main
  grid = AocUtils.read_chars('Day 9/input.txt')
  print part1(grid)
end

def part1(grid)
  changed = true
  while changed
    changed = false
    (0...grid.length).each do |i|
      (0...grid[i].length).each do |j|
        next unless grid[i][j] == '.'
        temp = findTileFor(grid, i, j)
        changed = true if temp != grid[i][j]
        grid[i][j] = temp
      end
    end
  end
  score(grid)
end

def findTileFor(grid, i, j)
  north = if i.zero?
            "blocked"
          else
            if ['7', 'F', '|'].include?(grid[i - 1][j])
              "connected"
            else
              ['L', 'J', '-', '#'].include?(grid[i - 1][j]) ? "blocked" : "not_clear"
            end
          end
  south = if i + 1 == grid.length
            "blocked"
          else
            if ['L', 'J', '|'].include?(grid[i + 1][j])
              "connected"
            else
              ['7', 'F', '-', '#'].include?(grid[i + 1][j]) ? "blocked" : "not_clear"
            end
          end
  west = if j.zero?
           "blocked"
         else
           if ['L', 'F', '-'].include?(grid[i][j - 1])
             "connected"
           else
             ['7', 'J', '|', '#'].include?(grid[i][j - 1]) ? "blocked" : "not_clear"
           end
         end
  east = if j + 1 == grid[0].length
           "blocked"
         else
           if ['7', 'J', '-'].include?(grid[i][j + 1])
             "connected"
           else
             ['L', 'F', '|', '#'].include?(grid[i][j + 1]) ? "blocked" : "not_clear"
           end
         end

  if (north == "connected" && east == "connected") || (south == "blocked" && west == "blocked")
    return 'L'
  end
  if (north == "blocked" && east == "blocked") || (south == "connected" && west == "connected")
    return '7'
  end
  if (north == "connected" && west == "connected") || (south == "blocked" && east == "blocked")
    return 'J'
  end
  if (north == "blocked" && west == "blocked") || (south == "connected" && east == "connected")
    return 'F'
  end
  if (north == "connected" && south == "connected") || (east == "blocked" && west == "blocked")
    return '|'
  end
  if (north == "blocked" && south == "blocked") || (east == "connected" && west == "connected")
    return '-'
  end
  '.'
end

def score(grid)
  dict = {'|' => 2, '-' => 3, 'F' => 5, '7' => 7, 'L' => 11, 'J' => 13, '#' => 0, '.' => 0}
  sum = 0
  (0...grid.length).each do |i|
    (0...grid[i].length).each do |j|
      sum += dict[grid[i][j]] * (1 + i + 1000*j)
    end
  end
  sum
end


main