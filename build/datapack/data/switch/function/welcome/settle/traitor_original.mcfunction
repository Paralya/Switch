
#> switch:welcome/settle/traitor_original
#
# @within	switch:maps/survival/traitor_original/regenerate
#			switch:welcome/close
#

execute if score #welcome_open switch.data matches 1.. in minecraft:overworld run return run forceload add 2032 2016 2160 2112
execute in minecraft:overworld run forceload remove 2032 2016 2160 2112

