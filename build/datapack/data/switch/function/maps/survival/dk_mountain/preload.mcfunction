
#> switch:maps/survival/dk_mountain/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/dk_mountain/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"dk_mountain",area:"6373 -4864 6437 -4800",camera:"6436 -4850"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6436 -4850

execute if score #preload switch.data matches 0 in switch:game run forceload add 6405 -4832
execute if score #preload switch.data matches 1 in switch:game run forceload add 6373 -4864
execute if score #preload switch.data matches 1 in switch:game run forceload add 6373 -4800
execute if score #preload switch.data matches 1 in switch:game run forceload add 6437 -4864
execute if score #preload switch.data matches 1 in switch:game run forceload add 6437 -4800

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/dk_mountain/preload 3t

