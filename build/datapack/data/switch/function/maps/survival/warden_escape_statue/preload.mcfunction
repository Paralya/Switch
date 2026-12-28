
#> switch:maps/survival/warden_escape_statue/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/warden_escape_statue/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"warden_escape_statue",area:"42 8021 106 8085",camera:"17 8078"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 17 8078

execute if score #preload switch.data matches 0 in switch:game run forceload add 74 8053
execute if score #preload switch.data matches 1 in switch:game run forceload add 42 8021
execute if score #preload switch.data matches 1 in switch:game run forceload add 42 8085
execute if score #preload switch.data matches 1 in switch:game run forceload add 106 8021
execute if score #preload switch.data matches 1 in switch:game run forceload add 106 8085

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/warden_escape_statue/preload 3t

