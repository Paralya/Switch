
#> switch:prestige/stage/leap
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/stage/depths/flood {height:8.5}
#			switch:prestige/ceremony/step_37 {height:5} [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#			switch:prestige/ceremony/step_43 {height:7} [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#			switch:prestige/ceremony/step_344 {height:8.6} [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#			switch:prestige/ceremony/step_353 {height:5} [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#
# @args		height (double)
#

$execute positioned ~ ~$(height) ~ run function switch:prestige/stage/line_up
$execute as @e[type=item_display,tag=switch.prestige.relic,distance=..48] at @s run tp @s ~ ~$(height) ~

