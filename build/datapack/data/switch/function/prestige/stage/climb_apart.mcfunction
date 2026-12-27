
#> switch:prestige/stage/climb_apart
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/stage/lift with storage switch:prestige ceremony.heroes[{slot:1}]
#			switch:prestige/stage/lift with storage switch:prestige ceremony.heroes[{slot:2}]
#			switch:prestige/stage/lift with storage switch:prestige ceremony.heroes[{slot:3}]
#			switch:prestige/stage/lift with storage switch:prestige ceremony.heroes[{slot:4}]
#			switch:prestige/stage/lift with storage switch:prestige ceremony.heroes[{slot:5}]
#			switch:prestige/stage/lift with storage switch:prestige ceremony.heroes[{slot:6}]
#			switch:prestige/stage/lift with storage switch:prestige ceremony.heroes[{slot:7}]
#			switch:prestige/stage/lift with storage switch:prestige ceremony.heroes[{slot:8}]
#
# @args		slot (int)
#			slope_x (unknown)
#			slope_z (unknown)
#

$data modify storage switch:prestige stage.slot set value $(slot)
$execute store result storage switch:prestige stage.x double $(slope_x) run scoreboard players get #lift_speed switch.data
$execute store result storage switch:prestige stage.z double $(slope_z) run scoreboard players get #lift_speed switch.data
function switch:prestige/stage/climb_beside with storage switch:prestige stage

