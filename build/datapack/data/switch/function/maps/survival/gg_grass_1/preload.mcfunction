
#> switch:maps/survival/gg_grass_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/gg_grass_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"gg_grass_1",area:"10021 8069 10021 8069",camera:"10012 8050"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10012 8050

execute if score #preload switch.data matches 0 in switch:game run forceload add 10021 8069

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/gg_grass_1/preload 3t

