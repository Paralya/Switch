
#> switch:maps/survival/floor_is_lava/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/floor_is_lava/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"floor_is_lava",area:"8018 2018 8082 2082",camera:"8070 2006"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 8070 2006

execute if score #preload switch.data matches 0 in switch:game run forceload add 8050 2050
execute if score #preload switch.data matches 1 in switch:game run forceload add 8018 2018
execute if score #preload switch.data matches 1 in switch:game run forceload add 8018 2082
execute if score #preload switch.data matches 1 in switch:game run forceload add 8082 2018
execute if score #preload switch.data matches 1 in switch:game run forceload add 8082 2082

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/floor_is_lava/preload 3t

