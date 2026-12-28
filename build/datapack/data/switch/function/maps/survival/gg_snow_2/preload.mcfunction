
#> switch:maps/survival/gg_snow_2/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/gg_snow_2/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"gg_snow_2",area:"10062 8069 10062 8069",camera:"10053 8053"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10053 8053

execute if score #preload switch.data matches 0 in switch:game run forceload add 10062 8069

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/gg_snow_2/preload 3t

