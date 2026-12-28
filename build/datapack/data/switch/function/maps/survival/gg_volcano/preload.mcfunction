
#> switch:maps/survival/gg_volcano/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/gg_volcano/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"gg_volcano",area:"10144 8023 10144 8023",camera:"10126 8041"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10126 8041

execute if score #preload switch.data matches 0 in switch:game run forceload add 10144 8023

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/gg_volcano/preload 3t

