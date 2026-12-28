
#> switch:maps/survival/gg_chamber/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/gg_chamber/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"gg_chamber",area:"10061 8116 10061 8116",camera:"10077 8099"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10077 8099

execute if score #preload switch.data matches 0 in switch:game run forceload add 10061 8116

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/gg_chamber/preload 3t

