say "running count_single_number_2"
data modify storage aoc:args current set from storage aoc:input_copy queue[0]
function aoc:add_2 with storage aoc:args
data remove storage aoc:input_copy queue[0]
execute if data storage aoc:input_copy queue[0] run function aoc:count_single_number_2