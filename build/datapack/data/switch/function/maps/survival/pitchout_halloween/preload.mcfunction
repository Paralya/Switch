
#> switch:maps/survival/pitchout_halloween/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/pitchout_halloween/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"pitchout_halloween",area:"10029 10029 10093 10093",camera:"10041 10102"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10041 10102

execute if score #preload switch.data matches 0 in switch:game run forceload add 10061 10061
execute if score #preload switch.data matches 1 in switch:game run forceload add 10029 10029
execute if score #preload switch.data matches 1 in switch:game run forceload add 10029 10093
execute if score #preload switch.data matches 1 in switch:game run forceload add 10093 10029
execute if score #preload switch.data matches 1 in switch:game run forceload add 10093 10093

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/pitchout_halloween/preload 3t

