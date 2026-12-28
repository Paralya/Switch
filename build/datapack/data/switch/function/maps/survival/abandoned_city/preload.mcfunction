
#> switch:maps/survival/abandoned_city/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/abandoned_city/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"abandoned_city",area:"8405 -1095 8597 -903",camera:"8635 -1227"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 8635 -1227

execute if score #preload switch.data matches 0 in switch:game run forceload add 8501 -999
execute if score #preload switch.data matches 1 in switch:game run forceload add 8469 -1031
execute if score #preload switch.data matches 1 in switch:game run forceload add 8469 -967
execute if score #preload switch.data matches 1 in switch:game run forceload add 8533 -1031
execute if score #preload switch.data matches 1 in switch:game run forceload add 8533 -967
execute if score #preload switch.data matches 2 in switch:game run forceload add 8437 -1063
execute if score #preload switch.data matches 2 in switch:game run forceload add 8437 -999
execute if score #preload switch.data matches 2 in switch:game run forceload add 8437 -935
execute if score #preload switch.data matches 2 in switch:game run forceload add 8501 -1063
execute if score #preload switch.data matches 2 in switch:game run forceload add 8501 -935
execute if score #preload switch.data matches 2 in switch:game run forceload add 8565 -1063
execute if score #preload switch.data matches 2 in switch:game run forceload add 8565 -999
execute if score #preload switch.data matches 2 in switch:game run forceload add 8565 -935
execute if score #preload switch.data matches 3 in switch:game run forceload add 8405 -1095
execute if score #preload switch.data matches 3 in switch:game run forceload add 8405 -1031
execute if score #preload switch.data matches 3 in switch:game run forceload add 8405 -967
execute if score #preload switch.data matches 3 in switch:game run forceload add 8405 -903
execute if score #preload switch.data matches 3 in switch:game run forceload add 8469 -1095
execute if score #preload switch.data matches 3 in switch:game run forceload add 8469 -903
execute if score #preload switch.data matches 3 in switch:game run forceload add 8533 -1095
execute if score #preload switch.data matches 3 in switch:game run forceload add 8533 -903
execute if score #preload switch.data matches 3 in switch:game run forceload add 8597 -1095
execute if score #preload switch.data matches 3 in switch:game run forceload add 8597 -1031
execute if score #preload switch.data matches 3 in switch:game run forceload add 8597 -967
execute if score #preload switch.data matches 3 in switch:game run forceload add 8597 -903

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/abandoned_city/preload 3t

