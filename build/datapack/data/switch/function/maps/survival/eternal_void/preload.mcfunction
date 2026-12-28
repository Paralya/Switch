
#> switch:maps/survival/eternal_void/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/eternal_void/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"eternal_void",area:"8018 -7982 8082 -7918",camera:"8070 -7994"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 8070 -7994

execute if score #preload switch.data matches 0 in switch:game run forceload add 8050 -7950
execute if score #preload switch.data matches 1 in switch:game run forceload add 8018 -7982
execute if score #preload switch.data matches 1 in switch:game run forceload add 8018 -7918
execute if score #preload switch.data matches 1 in switch:game run forceload add 8082 -7982
execute if score #preload switch.data matches 1 in switch:game run forceload add 8082 -7918

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/eternal_void/preload 3t

