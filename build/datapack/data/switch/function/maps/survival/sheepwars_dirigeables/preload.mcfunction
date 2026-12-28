
#> switch:maps/survival/sheepwars_dirigeables/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/sheepwars_dirigeables/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"sheepwars_dirigeables",area:"-9978 -7980 -9914 -7916",camera:"-9911 -7944"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -9911 -7944

execute if score #preload switch.data matches 0 in switch:game run forceload add -9946 -7948
execute if score #preload switch.data matches 1 in switch:game run forceload add -9978 -7980
execute if score #preload switch.data matches 1 in switch:game run forceload add -9978 -7916
execute if score #preload switch.data matches 1 in switch:game run forceload add -9914 -7980
execute if score #preload switch.data matches 1 in switch:game run forceload add -9914 -7916

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/sheepwars_dirigeables/preload 3t

