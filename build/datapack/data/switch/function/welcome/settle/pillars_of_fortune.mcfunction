
#> switch:welcome/settle/pillars_of_fortune
#
# @within	switch:maps/survival/pillars_of_fortune/regenerate
#			switch:welcome/close
#

execute if score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload add 9984 -12016 10111 -11889
execute unless score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload remove 9984 -12016 10111 -11889

