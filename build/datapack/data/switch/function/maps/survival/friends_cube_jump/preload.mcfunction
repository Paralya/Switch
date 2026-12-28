
#> switch:maps/survival/friends_cube_jump/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/friends_cube_jump/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"friends_cube_jump",area:"4017 16 4017 16",camera:"4023 4"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 4023 4

execute if score #preload switch.data matches 0 in switch:game run forceload add 4017 16

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/friends_cube_jump/preload 3t

