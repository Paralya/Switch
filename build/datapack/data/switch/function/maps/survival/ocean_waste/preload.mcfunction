
#> switch:maps/survival/ocean_waste/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/ocean_waste/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"ocean_waste",area:"8018 6018 8082 6082",camera:"8070 6006"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 8070 6006

execute if score #preload switch.data matches 0 in switch:game run forceload add 8050 6050
execute if score #preload switch.data matches 1 in switch:game run forceload add 8018 6018
execute if score #preload switch.data matches 1 in switch:game run forceload add 8018 6082
execute if score #preload switch.data matches 1 in switch:game run forceload add 8082 6018
execute if score #preload switch.data matches 1 in switch:game run forceload add 8082 6082

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/ocean_waste/preload 3t

