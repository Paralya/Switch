
#> switch:welcome/settle/gay_shooter
#
# @within	switch:maps/survival/gay_shooter/regenerate
#			switch:welcome/close
#

execute if score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload add 9984 -10016 10079 -9937
execute unless score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload remove 9984 -10016 10079 -9937

