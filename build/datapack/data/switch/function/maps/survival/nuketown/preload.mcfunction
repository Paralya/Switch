
#> switch:maps/survival/nuketown/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/nuketown/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"nuketown",area:"-3992 8014 -3800 8206",camera:"-3913 8105"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -3913 8105

execute if score #preload switch.data matches 0 in switch:game run forceload add -3896 8110
execute if score #preload switch.data matches 1 in switch:game run forceload add -3928 8078
execute if score #preload switch.data matches 1 in switch:game run forceload add -3928 8142
execute if score #preload switch.data matches 1 in switch:game run forceload add -3864 8078
execute if score #preload switch.data matches 1 in switch:game run forceload add -3864 8142
execute if score #preload switch.data matches 2 in switch:game run forceload add -3960 8046
execute if score #preload switch.data matches 2 in switch:game run forceload add -3960 8110
execute if score #preload switch.data matches 2 in switch:game run forceload add -3960 8174
execute if score #preload switch.data matches 2 in switch:game run forceload add -3896 8046
execute if score #preload switch.data matches 2 in switch:game run forceload add -3896 8174
execute if score #preload switch.data matches 2 in switch:game run forceload add -3832 8046
execute if score #preload switch.data matches 2 in switch:game run forceload add -3832 8110
execute if score #preload switch.data matches 2 in switch:game run forceload add -3832 8174
execute if score #preload switch.data matches 3 in switch:game run forceload add -3992 8014
execute if score #preload switch.data matches 3 in switch:game run forceload add -3992 8078
execute if score #preload switch.data matches 3 in switch:game run forceload add -3992 8142
execute if score #preload switch.data matches 3 in switch:game run forceload add -3992 8206
execute if score #preload switch.data matches 3 in switch:game run forceload add -3928 8014
execute if score #preload switch.data matches 3 in switch:game run forceload add -3928 8206
execute if score #preload switch.data matches 3 in switch:game run forceload add -3864 8014
execute if score #preload switch.data matches 3 in switch:game run forceload add -3864 8206
execute if score #preload switch.data matches 3 in switch:game run forceload add -3800 8014
execute if score #preload switch.data matches 3 in switch:game run forceload add -3800 8078
execute if score #preload switch.data matches 3 in switch:game run forceload add -3800 8142
execute if score #preload switch.data matches 3 in switch:game run forceload add -3800 8206

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/nuketown/preload 3t

