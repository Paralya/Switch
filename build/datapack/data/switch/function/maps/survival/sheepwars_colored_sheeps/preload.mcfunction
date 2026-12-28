
#> switch:maps/survival/sheepwars_colored_sheeps/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/sheepwars_colored_sheeps/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"sheepwars_colored_sheeps",area:"-3978 -11979 -3914 -11915",camera:"-3938 -11982"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -3938 -11982

execute if score #preload switch.data matches 0 in switch:game run forceload add -3946 -11947
execute if score #preload switch.data matches 1 in switch:game run forceload add -3978 -11979
execute if score #preload switch.data matches 1 in switch:game run forceload add -3978 -11915
execute if score #preload switch.data matches 1 in switch:game run forceload add -3914 -11979
execute if score #preload switch.data matches 1 in switch:game run forceload add -3914 -11915

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/sheepwars_colored_sheeps/preload 3t

