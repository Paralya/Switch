
#> switch:maps/survival/dark_forest_hills/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/dark_forest_hills/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"dark_forest_hills",area:"7 6046 135 6174",camera:"51 6191"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 51 6191

execute if score #preload switch.data matches 0 in switch:game run forceload add 71 6110
execute if score #preload switch.data matches 1 in switch:game run forceload add 39 6078
execute if score #preload switch.data matches 1 in switch:game run forceload add 39 6142
execute if score #preload switch.data matches 1 in switch:game run forceload add 103 6078
execute if score #preload switch.data matches 1 in switch:game run forceload add 103 6142
execute if score #preload switch.data matches 2 in switch:game run forceload add 7 6046
execute if score #preload switch.data matches 2 in switch:game run forceload add 7 6110
execute if score #preload switch.data matches 2 in switch:game run forceload add 7 6174
execute if score #preload switch.data matches 2 in switch:game run forceload add 71 6046
execute if score #preload switch.data matches 2 in switch:game run forceload add 71 6174
execute if score #preload switch.data matches 2 in switch:game run forceload add 135 6046
execute if score #preload switch.data matches 2 in switch:game run forceload add 135 6110
execute if score #preload switch.data matches 2 in switch:game run forceload add 135 6174

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/dark_forest_hills/preload 3t

