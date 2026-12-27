
#> switch:welcome/settle/switch_space
#
# @within	switch:maps/survival/switch_space/regenerate
#			switch:welcome/close
#

execute if score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload add -160 -160 175 15
execute unless score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload remove -160 -160 175 15

execute if score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload add -160 16 175 175
execute unless score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload remove -160 16 175 175

execute in minecraft:overworld run forceload add 0 0

