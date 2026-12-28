
#> switch:maps/survival/stardust_boss_zone/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/stardust_boss_zone/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"stardust_boss_zone",area:"-7998 -9981 -7870 -9853",camera:"-7902 -9868"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -7902 -9868

execute if score #preload switch.data matches 0 in switch:game run forceload add -7934 -9917
execute if score #preload switch.data matches 1 in switch:game run forceload add -7966 -9949
execute if score #preload switch.data matches 1 in switch:game run forceload add -7966 -9885
execute if score #preload switch.data matches 1 in switch:game run forceload add -7902 -9949
execute if score #preload switch.data matches 1 in switch:game run forceload add -7902 -9885
execute if score #preload switch.data matches 2 in switch:game run forceload add -7998 -9981
execute if score #preload switch.data matches 2 in switch:game run forceload add -7998 -9917
execute if score #preload switch.data matches 2 in switch:game run forceload add -7998 -9853
execute if score #preload switch.data matches 2 in switch:game run forceload add -7934 -9981
execute if score #preload switch.data matches 2 in switch:game run forceload add -7934 -9853
execute if score #preload switch.data matches 2 in switch:game run forceload add -7870 -9981
execute if score #preload switch.data matches 2 in switch:game run forceload add -7870 -9917
execute if score #preload switch.data matches 2 in switch:game run forceload add -7870 -9853

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/stardust_boss_zone/preload 3t

