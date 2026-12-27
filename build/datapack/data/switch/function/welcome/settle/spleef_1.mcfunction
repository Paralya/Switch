
#> switch:welcome/settle/spleef_1
#
# @within	switch:maps/survival/spleef_1/regenerate
#			switch:welcome/close
#

execute if score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload add 1984 -6016 2095 -5889
execute unless score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload remove 1984 -6016 2095 -5889

