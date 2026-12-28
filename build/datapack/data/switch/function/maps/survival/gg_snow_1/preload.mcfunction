
#> switch:maps/survival/gg_snow_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/gg_snow_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"gg_snow_1",area:"10062 8023 10062 8023",camera:"10051 8040"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10051 8040

execute if score #preload switch.data matches 0 in switch:game run forceload add 10062 8023

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/gg_snow_1/preload 3t

