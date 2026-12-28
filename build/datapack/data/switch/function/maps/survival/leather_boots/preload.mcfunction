
#> switch:maps/survival/leather_boots/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/leather_boots/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"leather_boots",area:"8018 4018 8082 4082",camera:"8070 4006"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 8070 4006

execute if score #preload switch.data matches 0 in switch:game run forceload add 8050 4050
execute if score #preload switch.data matches 1 in switch:game run forceload add 8018 4018
execute if score #preload switch.data matches 1 in switch:game run forceload add 8018 4082
execute if score #preload switch.data matches 1 in switch:game run forceload add 8082 4018
execute if score #preload switch.data matches 1 in switch:game run forceload add 8082 4082

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/leather_boots/preload 3t

