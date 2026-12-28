
#> switch:maps/survival/switch_space/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/switch_space/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"switch_space",area:"-96 -96 96 96",camera:"44 99"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 44 99

execute if score #preload switch.data matches 0 in switch:game run forceload add 0 0
execute if score #preload switch.data matches 1 in switch:game run forceload add -32 -32
execute if score #preload switch.data matches 1 in switch:game run forceload add -32 32
execute if score #preload switch.data matches 1 in switch:game run forceload add 32 -32
execute if score #preload switch.data matches 1 in switch:game run forceload add 32 32
execute if score #preload switch.data matches 2 in switch:game run forceload add -64 -64
execute if score #preload switch.data matches 2 in switch:game run forceload add -64 0
execute if score #preload switch.data matches 2 in switch:game run forceload add -64 64
execute if score #preload switch.data matches 2 in switch:game run forceload add 0 -64
execute if score #preload switch.data matches 2 in switch:game run forceload add 0 64
execute if score #preload switch.data matches 2 in switch:game run forceload add 64 -64
execute if score #preload switch.data matches 2 in switch:game run forceload add 64 0
execute if score #preload switch.data matches 2 in switch:game run forceload add 64 64
execute if score #preload switch.data matches 3 in switch:game run forceload add -96 -96
execute if score #preload switch.data matches 3 in switch:game run forceload add -96 -32
execute if score #preload switch.data matches 3 in switch:game run forceload add -96 32
execute if score #preload switch.data matches 3 in switch:game run forceload add -96 96
execute if score #preload switch.data matches 3 in switch:game run forceload add -32 -96
execute if score #preload switch.data matches 3 in switch:game run forceload add -32 96
execute if score #preload switch.data matches 3 in switch:game run forceload add 32 -96
execute if score #preload switch.data matches 3 in switch:game run forceload add 32 96
execute if score #preload switch.data matches 3 in switch:game run forceload add 96 -96
execute if score #preload switch.data matches 3 in switch:game run forceload add 96 -32
execute if score #preload switch.data matches 3 in switch:game run forceload add 96 32
execute if score #preload switch.data matches 3 in switch:game run forceload add 96 96

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/switch_space/preload 3t

