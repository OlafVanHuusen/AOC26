$scoreboard players set #a aoc $(a)
$scoreboard players set #b aoc $(b)
$scoreboard players set #c aoc $(c)

scoreboard players operation #result aoc = #a aoc
scoreboard players operation #result aoc *= #b aoc
scoreboard players operation #result aoc *= #c aoc

title @a times 10 100 20
$title @a subtitle [{"text":"$(a) × $(b) × $(c)","color":"gray"}]
title @a title [{"text":"Result: ","color":"gold","bold":true},{"score":{"name":"#result","objective":"aoc"},"color":"yellow","bold":true}]