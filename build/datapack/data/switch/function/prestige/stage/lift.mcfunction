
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
execute if score #lift_left switch.data matches 54.. run return run function switch:prestige/stage/climb with storage switch:prestige stage
function switch:prestige/stage/climb_apart with storage switch:prestige ceremony.heroes[{slot:1}]
function switch:prestige/stage/climb_apart with storage switch:prestige ceremony.heroes[{slot:2}]
function switch:prestige/stage/climb_apart with storage switch:prestige ceremony.heroes[{slot:3}]
function switch:prestige/stage/climb_apart with storage switch:prestige ceremony.heroes[{slot:4}]
function switch:prestige/stage/climb_apart with storage switch:prestige ceremony.heroes[{slot:5}]
function switch:prestige/stage/climb_apart with storage switch:prestige ceremony.heroes[{slot:6}]
function switch:prestige/stage/climb_apart with storage switch:prestige ceremony.heroes[{slot:7}]
function switch:prestige/stage/climb_apart with storage switch:prestige ceremony.heroes[{slot:8}]

