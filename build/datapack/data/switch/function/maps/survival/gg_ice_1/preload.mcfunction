
#> switch:maps/survival/gg_ice_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/gg_ice_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"gg_ice_1",area:"10103 8069 10103 8069",camera:"10091 8091"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10091 8091

execute if score #preload switch.data matches 0 in switch:game run forceload add 10103 8069

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/gg_ice_1/preload 3t

