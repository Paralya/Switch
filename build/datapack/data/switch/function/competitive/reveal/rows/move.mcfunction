
#> switch:competitive/reveal/rows/move
#
# @executed	in switch:competitive
#
# @within	switch:competitive/reveal/rows/rank {slot:1}
#			switch:competitive/reveal/rows/rank {slot:2}
#			switch:competitive/reveal/rows/rank {slot:3}
#			switch:competitive/reveal/rows/rank {slot:4}
#			switch:competitive/reveal/rows/rank {slot:5}
#			switch:competitive/reveal/rows/rank {slot:6}
#			switch:competitive/reveal/rows/rank {slot:7}
#			switch:competitive/reveal/rows/rank {slot:8}
#
# @args		slot (int)
#

scoreboard players set #moved switch.competitive 1
$scoreboard players operation #rise switch.competitive = #row_$(slot) switch.competitive
$scoreboard players operation #rise switch.competitive -= #rank_$(slot) switch.competitive
$scoreboard players operation #row_$(slot) switch.competitive = #rank_$(slot) switch.competitive
$data modify storage switch:competitive temp.move set value {slot:$(slot)}
scoreboard players operation #rise switch.competitive *= #row_height switch.competitive
execute store result storage switch:competitive temp.move.rise double 0.01 run scoreboard players get #rise switch.competitive
function switch:competitive/reveal/rows/slide with storage switch:competitive temp.move

