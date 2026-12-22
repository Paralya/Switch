
#> switch:prestige/stage/lift
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/stage/tick
#

scoreboard players remove #lift_left switch.data 1
execute if score #lift_left switch.data matches 40.. run scoreboard players add #lift_speed switch.data 1250
execute unless score #lift_left switch.data matches 40.. run scoreboard players remove #lift_speed switch.data 1250
execute store result storage switch:prestige stage.lift double 0.00001 run scoreboard players get #lift_speed switch.data
function switch:prestige/stage/climb with storage switch:prestige stage

