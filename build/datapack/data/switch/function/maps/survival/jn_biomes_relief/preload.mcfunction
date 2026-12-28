
#> switch:maps/survival/jn_biomes_relief/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/jn_biomes_relief/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"jn_biomes_relief",area:"-9965 6005 -9837 6133",camera:"-9841 6032"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -9841 6032

execute if score #preload switch.data matches 0 in switch:game run forceload add -9901 6069
execute if score #preload switch.data matches 1 in switch:game run forceload add -9933 6037
execute if score #preload switch.data matches 1 in switch:game run forceload add -9933 6101
execute if score #preload switch.data matches 1 in switch:game run forceload add -9869 6037
execute if score #preload switch.data matches 1 in switch:game run forceload add -9869 6101
execute if score #preload switch.data matches 2 in switch:game run forceload add -9965 6005
execute if score #preload switch.data matches 2 in switch:game run forceload add -9965 6069
execute if score #preload switch.data matches 2 in switch:game run forceload add -9965 6133
execute if score #preload switch.data matches 2 in switch:game run forceload add -9901 6005
execute if score #preload switch.data matches 2 in switch:game run forceload add -9901 6133
execute if score #preload switch.data matches 2 in switch:game run forceload add -9837 6005
execute if score #preload switch.data matches 2 in switch:game run forceload add -9837 6069
execute if score #preload switch.data matches 2 in switch:game run forceload add -9837 6133

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/jn_biomes_relief/preload 3t

