
#> switch:maps/survival/adraik_big_ball/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/adraik_big_ball/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"adraik_big_ball",area:"6007 2006 6199 2198",camera:"6148 2070"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6148 2070

execute if score #preload switch.data matches 0 in switch:game run forceload add 6103 2102
execute if score #preload switch.data matches 1 in switch:game run forceload add 6071 2070
execute if score #preload switch.data matches 1 in switch:game run forceload add 6071 2134
execute if score #preload switch.data matches 1 in switch:game run forceload add 6135 2070
execute if score #preload switch.data matches 1 in switch:game run forceload add 6135 2134
execute if score #preload switch.data matches 2 in switch:game run forceload add 6039 2038
execute if score #preload switch.data matches 2 in switch:game run forceload add 6039 2102
execute if score #preload switch.data matches 2 in switch:game run forceload add 6039 2166
execute if score #preload switch.data matches 2 in switch:game run forceload add 6103 2038
execute if score #preload switch.data matches 2 in switch:game run forceload add 6103 2166
execute if score #preload switch.data matches 2 in switch:game run forceload add 6167 2038
execute if score #preload switch.data matches 2 in switch:game run forceload add 6167 2102
execute if score #preload switch.data matches 2 in switch:game run forceload add 6167 2166
execute if score #preload switch.data matches 3 in switch:game run forceload add 6007 2006
execute if score #preload switch.data matches 3 in switch:game run forceload add 6007 2070
execute if score #preload switch.data matches 3 in switch:game run forceload add 6007 2134
execute if score #preload switch.data matches 3 in switch:game run forceload add 6007 2198
execute if score #preload switch.data matches 3 in switch:game run forceload add 6071 2006
execute if score #preload switch.data matches 3 in switch:game run forceload add 6071 2198
execute if score #preload switch.data matches 3 in switch:game run forceload add 6135 2006
execute if score #preload switch.data matches 3 in switch:game run forceload add 6135 2198
execute if score #preload switch.data matches 3 in switch:game run forceload add 6199 2006
execute if score #preload switch.data matches 3 in switch:game run forceload add 6199 2070
execute if score #preload switch.data matches 3 in switch:game run forceload add 6199 2134
execute if score #preload switch.data matches 3 in switch:game run forceload add 6199 2198

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/adraik_big_ball/preload 3t

