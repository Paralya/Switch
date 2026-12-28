
#> switch:maps/survival/pitchout_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/pitchout_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"pitchout_1",area:"2018 18 2082 82",camera:"2081 65"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 2081 65

execute if score #preload switch.data matches 0 in switch:game run forceload add 2050 50
execute if score #preload switch.data matches 1 in switch:game run forceload add 2018 18
execute if score #preload switch.data matches 1 in switch:game run forceload add 2018 82
execute if score #preload switch.data matches 1 in switch:game run forceload add 2082 18
execute if score #preload switch.data matches 1 in switch:game run forceload add 2082 82

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/pitchout_1/preload 3t

