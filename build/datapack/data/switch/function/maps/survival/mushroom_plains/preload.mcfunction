
#> switch:maps/survival/mushroom_plains/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/mushroom_plains/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"mushroom_plains",area:"-1971 -3971 -1907 -3907",camera:"-1957 -3884"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -1957 -3884

execute if score #preload switch.data matches 0 in switch:game run forceload add -1939 -3939
execute if score #preload switch.data matches 1 in switch:game run forceload add -1971 -3971
execute if score #preload switch.data matches 1 in switch:game run forceload add -1971 -3907
execute if score #preload switch.data matches 1 in switch:game run forceload add -1907 -3971
execute if score #preload switch.data matches 1 in switch:game run forceload add -1907 -3907

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/mushroom_plains/preload 3t

