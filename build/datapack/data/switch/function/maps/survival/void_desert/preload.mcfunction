
#> switch:maps/survival/void_desert/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/void_desert/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"void_desert",area:"2018 8018 2082 8082",camera:"2070 8006"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 2070 8006

execute if score #preload switch.data matches 0 in switch:game run forceload add 2050 8050
execute if score #preload switch.data matches 1 in switch:game run forceload add 2018 8018
execute if score #preload switch.data matches 1 in switch:game run forceload add 2018 8082
execute if score #preload switch.data matches 1 in switch:game run forceload add 2082 8018
execute if score #preload switch.data matches 1 in switch:game run forceload add 2082 8082

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/void_desert/preload 3t

