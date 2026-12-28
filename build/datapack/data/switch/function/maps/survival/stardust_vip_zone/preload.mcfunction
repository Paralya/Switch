
#> switch:maps/survival/stardust_vip_zone/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/stardust_vip_zone/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"stardust_vip_zone",area:"24 -9989 88 -9925",camera:"56 -9984"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 56 -9984

execute if score #preload switch.data matches 0 in switch:game run forceload add 56 -9957
execute if score #preload switch.data matches 1 in switch:game run forceload add 24 -9989
execute if score #preload switch.data matches 1 in switch:game run forceload add 24 -9925
execute if score #preload switch.data matches 1 in switch:game run forceload add 88 -9989
execute if score #preload switch.data matches 1 in switch:game run forceload add 88 -9925

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/stardust_vip_zone/preload 3t

