
#> switch:maps/survival/gg_grass_3/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/gg_grass_3/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"gg_grass_3",area:"10144 8115 10144 8115",camera:"10152 8097"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10152 8097

execute if score #preload switch.data matches 0 in switch:game run forceload add 10144 8115

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/gg_grass_3/preload 3t

