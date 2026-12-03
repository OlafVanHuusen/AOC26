require 'aoc_utils'


def main
  input_grid = AocUtils.read_chars('Day 3/input.txt').map{ |row| row.map { |char| char == '#' ? 1 : 0}}
  #print part1(input_grid)
  print part2(input_grid)
end

def part2(input_grid)
  squares = 0
  (0...input_grid.length - 1).each do |i|
    (0..input_grid[i].length - 1).each do |j|
      next unless input_grid[i][j] == 1
      x = j > i ? j - i : 0
      (i + 1..input_grid.length - 1 - x).each do |k|
        next unless input_grid[k][j] == 1
        if input_grid[i][j + k - i] == 1 && input_grid[k][j + k - i] == 1
          squares += 1
        end
      end

      (i + 1..input_grid.length - 1).each do |k|
        (0..j-1).each do |l|
          if input_grid[k][l] == 1
            down = k - i
            left = j - l
            begin
              if input_grid[i + left][j + down] == 1 && input_grid[k + left][l + down] == 1
                squares += 1
              end
            rescue NoMethodError => e
              #skip
            end
          end
        end

      end
    end
  end
  squares
end

def part1(input_grid)
  squares = 0
  (0...input_grid.length - 1).each do |i|
    (0..input_grid[i].length - 1).each do |j|
      next unless input_grid[i][j] == 1
      x = j > i ? j - i : 0
      (i + 1..input_grid.length - 1 - x).each do |k|
        next unless input_grid[k][j] == 1
        if input_grid[i][j + k - i] == 1 && input_grid[k][j + k - i] == 1
          squares += 1
        end
      end
    end
  end
  squares
end


main