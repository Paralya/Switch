
#> switch:maps/survival/boat_race_2/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/boat_race_2/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"boat_race_2",area:"-7982 -5970 -7918 -5906",camera:"-7995 -5960"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -7995 -5960

execute if score #preload switch.data matches 0 in switch:game run forceload add -7950 -5938
execute if score #preload switch.data matches 1 in switch:game run forceload add -7982 -5970
execute if score #preload switch.data matches 1 in switch:game run forceload add -7982 -5906
execute if score #preload switch.data matches 1 in switch:game run forceload add -7918 -5970
execute if score #preload switch.data matches 1 in switch:game run forceload add -7918 -5906

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/boat_race_2/preload 3t

