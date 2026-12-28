
#> switch:maps/survival/area_51/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/area_51/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"area_51",area:"22 2031 86 2095",camera:"46 2056"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 46 2056

execute if score #preload switch.data matches 0 in switch:game run forceload add 54 2063
execute if score #preload switch.data matches 1 in switch:game run forceload add 22 2031
execute if score #preload switch.data matches 1 in switch:game run forceload add 22 2095
execute if score #preload switch.data matches 1 in switch:game run forceload add 86 2031
execute if score #preload switch.data matches 1 in switch:game run forceload add 86 2095

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/area_51/preload 3t

