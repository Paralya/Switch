
#> switch:welcome/settle/bombardement
#
# @within	switch:maps/survival/bombardement/regenerate
#			switch:welcome/close
#

execute if score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload add 9984 1984 10127 2111
execute unless score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload remove 9984 1984 10127 2111

