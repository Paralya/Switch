
#> switch:maps/survival/torg_arena/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/torg_arena/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"torg_arena",area:"8018 8018 8082 8082",camera:"8005 8038"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 8005 8038

execute if score #preload switch.data matches 0 in switch:game run forceload add 8050 8050
execute if score #preload switch.data matches 1 in switch:game run forceload add 8018 8018
execute if score #preload switch.data matches 1 in switch:game run forceload add 8018 8082
execute if score #preload switch.data matches 1 in switch:game run forceload add 8082 8018
execute if score #preload switch.data matches 1 in switch:game run forceload add 8082 8082

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/torg_arena/preload 3t

