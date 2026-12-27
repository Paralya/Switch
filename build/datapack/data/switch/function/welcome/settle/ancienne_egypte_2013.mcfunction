
#> switch:welcome/settle/ancienne_egypte_2013
#
# @within	switch:maps/survival/ancienne_egypte_2013/regenerate
#			switch:welcome/close
#

execute if score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload add 5984 10000 6111 10127
execute unless score #welcome_open switch.data matches 1.. in minecraft:overworld run forceload remove 5984 10000 6111 10127

