
#> switch:maps/survival/gg_desert_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/gg_desert_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"gg_desert_1",area:"10144 8069 10144 8069",camera:"10158 8053"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10158 8053

execute if score #preload switch.data matches 0 in switch:game run forceload add 10144 8069

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/gg_desert_1/preload 3t

