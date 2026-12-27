
#> switch:prestige/ceremony/step_28
#
# @within	switch:prestige/ceremony/tick
#

function switch:prestige/ceremony/viewer/title with storage switch:prestige ceremony
execute in minecraft:overworld positioned 0.5 69 0.5 run function switch:prestige/stage/take_off with storage switch:prestige formation

scoreboard players add #ceremony_step switch.data 1

