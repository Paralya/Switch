
#> switch:maps/survival/sheepwars_plateforme/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/sheepwars_plateforme/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"sheepwars_plateforme",area:"-9992 5 -9928 69",camera:"-9981 59"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -9981 59

execute if score #preload switch.data matches 0 in switch:game run forceload add -9960 37
execute if score #preload switch.data matches 1 in switch:game run forceload add -9992 5
execute if score #preload switch.data matches 1 in switch:game run forceload add -9992 69
execute if score #preload switch.data matches 1 in switch:game run forceload add -9928 5
execute if score #preload switch.data matches 1 in switch:game run forceload add -9928 69

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/sheepwars_plateforme/preload 3t

