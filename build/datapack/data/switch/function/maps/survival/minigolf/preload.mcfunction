
#> switch:maps/survival/minigolf/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/minigolf/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"minigolf",area:"10019 8006 10147 8134",camera:"10082 8068"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10082 8068

execute if score #preload switch.data matches 0 in switch:game run forceload add 10083 8070
execute if score #preload switch.data matches 1 in switch:game run forceload add 10051 8038
execute if score #preload switch.data matches 1 in switch:game run forceload add 10051 8102
execute if score #preload switch.data matches 1 in switch:game run forceload add 10115 8038
execute if score #preload switch.data matches 1 in switch:game run forceload add 10115 8102
execute if score #preload switch.data matches 2 in switch:game run forceload add 10019 8006
execute if score #preload switch.data matches 2 in switch:game run forceload add 10019 8070
execute if score #preload switch.data matches 2 in switch:game run forceload add 10019 8134
execute if score #preload switch.data matches 2 in switch:game run forceload add 10083 8006
execute if score #preload switch.data matches 2 in switch:game run forceload add 10083 8134
execute if score #preload switch.data matches 2 in switch:game run forceload add 10147 8006
execute if score #preload switch.data matches 2 in switch:game run forceload add 10147 8070
execute if score #preload switch.data matches 2 in switch:game run forceload add 10147 8134

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/minigolf/preload 3t

