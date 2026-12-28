
#> switch:maps/survival/sky_island_tower/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/sky_island_tower/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"sky_island_tower",area:"-7983 8015 -7919 8079",camera:"-7974 8099"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -7974 8099

execute if score #preload switch.data matches 0 in switch:game run forceload add -7951 8047
execute if score #preload switch.data matches 1 in switch:game run forceload add -7983 8015
execute if score #preload switch.data matches 1 in switch:game run forceload add -7983 8079
execute if score #preload switch.data matches 1 in switch:game run forceload add -7919 8015
execute if score #preload switch.data matches 1 in switch:game run forceload add -7919 8079

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/sky_island_tower/preload 3t

