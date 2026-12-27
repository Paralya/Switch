
#> switch:welcome/settle/traitor_original
#
# @within	switch:maps/survival/traitor_original/regenerate
#			switch:welcome/close
#

execute if score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload add 2000 2000 2191 2159
execute unless score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload remove 2000 2000 2191 2159

