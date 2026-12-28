
#> switch:maps/survival/elza_dual_biomes/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/elza_dual_biomes/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"elza_dual_biomes",area:"-1979 -11979 -1979 -11979",camera:"-1964 -11968"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -1964 -11968

execute if score #preload switch.data matches 0 in switch:game run forceload add -1979 -11979

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/elza_dual_biomes/preload 3t

