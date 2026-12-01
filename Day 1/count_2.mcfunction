data modify storage aoc:input_copy queue set from storage aoc:input numbers
scoreboard objectives remove aoc
scoreboard objectives add aoc dummy
data merge storage aoc:args {current:0}
function aoc:count_single_number_2
scoreboard objectives setdisplay sidebar aoc