
#> switch:maps/survival/sheepwars_bonbons/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/sheepwars_bonbons/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"sheepwars_bonbons",area:"-9990 2025 -9926 2089",camera:"-9937 2088"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -9937 2088

execute if score #preload switch.data matches 0 in switch:game run forceload add -9958 2057
execute if score #preload switch.data matches 1 in switch:game run forceload add -9990 2025
execute if score #preload switch.data matches 1 in switch:game run forceload add -9990 2089
execute if score #preload switch.data matches 1 in switch:game run forceload add -9926 2025
execute if score #preload switch.data matches 1 in switch:game run forceload add -9926 2089

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/sheepwars_bonbons/preload 3t

