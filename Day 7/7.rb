require 'aoc_utils'
require 'z3'

def main
  input_lines = read_strings('Day 7/input.txt')
  is_ats, is_froms, is_betweens = parse_input(input_lines)
  #print part1(is_ats, is_froms, is_betweens)
  print part2(is_ats, is_froms, is_betweens)
end

def part2(is_ats, is_froms, is_betweens)
  solve_equation_for_x(is_ats, is_froms, is_betweens)
end

def part1(is_ats, is_froms, is_betweens)
  populate_all(is_ats, is_froms, is_betweens)['SHOVEL']
end

def solve_equation_for_x(is_ats, is_froms, is_betweens)
  all_variables = is_ats.map{ |n| n[0] }.union(is_froms.map{ |n| n[0] }).union(is_betweens.map{ |n| n[0] }).union(is_froms.map{ |n| n[3] }).union(is_betweens.map{ |n| n[1] }).union(is_betweens.map{ |n| n[2] })
  z3_vars = all_variables.to_h { |name| [name, [Z3.Real("#{name}_x"), Z3.Real("#{name}_y")]] }
  solver = Z3::Solver.new
  is_ats.each do |var, x, y|
    solver.assert(z3_vars[var][0] == x.to_i)
    solver.assert(z3_vars[var][1] == y.to_i)
  end
  is_froms.each do |var, dx, dy, var2|
    solver.assert(z3_vars[var][0] == z3_vars[var2][0] + dx.to_i)
    solver.assert(z3_vars[var][1] == z3_vars[var2][1] + dy.to_i)
  end
  is_betweens.each do |var, a, b|
    solver.assert(z3_vars[var][0] * 2 == z3_vars[a][0] + z3_vars[b][0])
    solver.assert(z3_vars[var][1] * 2 == z3_vars[a][1] + z3_vars[b][1])
  end

  #need to ask if its satisfiable lol
  solver.satisfiable?

  x = z3_vars['X'].map { |v| solver.model[v] }
  x
end

def is_next_to?(cords_a, cords_b)
  cords_a[0] - cords_b[0] >= -5 && cords_a[1] - cords_b[1] >= -5 && cords_a[0] - cords_b[0] <= 5 && cords_a[1] - cords_b[1] <= 5 && cords_a != cords_b
end

#retired
def populate_all_extended(is_ats, is_froms, is_betweens)
  all_locations = is_ats.map{ |n| n[0] }.union(is_froms.map{ |n| n[0] }).union(is_betweens.map{ |n| n[0] }).union(is_froms.map{ |n| n[3] }).union(is_betweens.map{ |n| n[1] }).union(is_betweens.map{ |n| n[2] })
  all_locations_map = {}
  is_ats.each do |a|
    all_locations_map[a[0]] = [a[1].to_i, a[2].to_i]
  end
  changed = true
  while all_locations_map.keys.length < all_locations.length && changed
    changed = false
    queue = is_froms.filter { |loc| all_locations_map.keys.include?(loc[3]) && !all_locations_map.keys.include?(loc[0]) }
    queue.each do |is_from|
      changed = true
      x, y = all_locations_map[is_from[3]]
      all_locations_map[is_from[0]] = [x + is_from[1].to_i, y + is_from[2].to_i]
    end

    queue = is_betweens.filter { |loc| all_locations_map.keys.include?(loc[1]) && all_locations_map.keys.include?(loc[2]) && !all_locations_map.keys.include?(loc[0]) }
    queue.each do |is_between|
      changed = true
      cords_a = all_locations_map[is_between[1]]
      cords_b = all_locations_map[is_between[2]]
      all_locations_map[is_between[0]] = [(cords_a[0].to_i + cords_b[0].to_i) / 2, (cords_a[1].to_i + cords_b[1].to_i) / 2]
    end

    queue = is_froms.filter { |loc| all_locations_map.keys.include?(loc[0]) && !all_locations_map.keys.include?(loc[3]) }
    queue.each do |is_from|
      changed = true
      x, y = all_locations_map[is_from[0]]
      all_locations_map[is_from[3]] = [x - is_from[1].to_i, y - is_from[2].to_i]
    end

    queue = is_betweens.filter { |loc| all_locations_map.keys.include?(loc[0]) && all_locations_map.keys.include?(loc[2]) && !all_locations_map.keys.include?(loc[1]) }
    queue.each do |is_between|
      changed = true
      cords_a = all_locations_map[is_between[0]]
      cords_b = all_locations_map[is_between[2]]
      temp_x = cords_b[0] - cords_a[0]
      temp_y = cords_b[1] - cords_a[1]
      all_locations_map[is_between[1]] = [cords_b[0] - 2 * temp_x, cords_b[1] - 2 * temp_y]
    end

    queue = is_betweens.filter { |loc| all_locations_map.keys.include?(loc[0]) && all_locations_map.keys.include?(loc[1]) && !all_locations_map.keys.include?(loc[2]) }
    queue.each do |is_between|
      changed = true
      cords_a = all_locations_map[is_between[0]]
      cords_b = all_locations_map[is_between[1]]
      temp_x = cords_b[0] - cords_a[0]
      temp_y = cords_b[1] - cords_a[1]
      all_locations_map[is_between[2]] = [cords_b[0] - 2 * temp_x, cords_b[1] - 2 * temp_y]
    end
  end


  all_locations_map
end

def populate_all(is_ats, is_froms, is_betweens)
  all_locations = is_ats.map{ |n| n[0] }.union(is_froms.map{ |n| n[0] }).union(is_betweens.map{ |n| n[0] })
  all_locations_map = {}
  is_ats.each do |a|
    all_locations_map[a[0]] = [a[1].to_i, a[2].to_i]
  end
  changed = true
  while all_locations_map.keys.length < all_locations.length && changed
    changed = false
    queue = is_froms.filter { |loc| all_locations_map.keys.include?(loc[3]) && !all_locations_map.keys.include?(loc[0]) }
    queue.each do |is_from|
      changed = true
      x, y = all_locations_map[is_from[3]]
      all_locations_map[is_from[0]] = [x + is_from[1].to_i, y + is_from[2].to_i]
    end

    queue = is_betweens.filter { |loc| all_locations_map.keys.include?(loc[1]) && all_locations_map.keys.include?(loc[2]) && !all_locations_map.keys.include?(loc[0]) }
    queue.each do |is_between|
      changed = true
      cords_a = all_locations_map[is_between[1]]
      cords_b = all_locations_map[is_between[2]]
      all_locations_map[is_between[0]] = [(cords_a[0].to_i + cords_b[0].to_i) / 2, (cords_a[1].to_i + cords_b[1].to_i) / 2]
    end
  end
  all_locations_map
end

def parse_input(input_lines)
  is_ats = input_lines.filter { |line| line.include?('at') }.map { |line| line.split(/[ ,]/).values_at(0, 3, 4) }
  is_froms = input_lines.filter { |line| line.include?('from') }.map { |line| line.split(/[ ,]/).values_at(0, 2, 3, 5) }
  is_betweens = input_lines.filter { |line| line.include?('between') }.map { |line| line.split(/[ ,]/).values_at(0, 3, 5) }
  [is_ats, is_froms, is_betweens]
end

def read_strings(filename)
  strings = []
  File.open(filename).each_line do |line|
    strings << line.strip
  end
  strings
end


main