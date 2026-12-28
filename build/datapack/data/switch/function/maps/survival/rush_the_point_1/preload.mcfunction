
#> switch:maps/survival/rush_the_point_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/rush_the_point_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"rush_the_point_1",area:"-1996 4004 -1804 4196",camera:"-1861 4062"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -1861 4062

execute if score #preload switch.data matches 0 in switch:game run forceload add -1900 4100
execute if score #preload switch.data matches 1 in switch:game run forceload add -1932 4068
execute if score #preload switch.data matches 1 in switch:game run forceload add -1932 4132
execute if score #preload switch.data matches 1 in switch:game run forceload add -1868 4068
execute if score #preload switch.data matches 1 in switch:game run forceload add -1868 4132
execute if score #preload switch.data matches 2 in switch:game run forceload add -1964 4036
execute if score #preload switch.data matches 2 in switch:game run forceload add -1964 4100
execute if score #preload switch.data matches 2 in switch:game run forceload add -1964 4164
execute if score #preload switch.data matches 2 in switch:game run forceload add -1900 4036
execute if score #preload switch.data matches 2 in switch:game run forceload add -1900 4164
execute if score #preload switch.data matches 2 in switch:game run forceload add -1836 4036
execute if score #preload switch.data matches 2 in switch:game run forceload add -1836 4100
execute if score #preload switch.data matches 2 in switch:game run forceload add -1836 4164
execute if score #preload switch.data matches 3 in switch:game run forceload add -1996 4004
execute if score #preload switch.data matches 3 in switch:game run forceload add -1996 4068
execute if score #preload switch.data matches 3 in switch:game run forceload add -1996 4132
execute if score #preload switch.data matches 3 in switch:game run forceload add -1996 4196
execute if score #preload switch.data matches 3 in switch:game run forceload add -1932 4004
execute if score #preload switch.data matches 3 in switch:game run forceload add -1932 4196
execute if score #preload switch.data matches 3 in switch:game run forceload add -1868 4004
execute if score #preload switch.data matches 3 in switch:game run forceload add -1868 4196
execute if score #preload switch.data matches 3 in switch:game run forceload add -1804 4004
execute if score #preload switch.data matches 3 in switch:game run forceload add -1804 4068
execute if score #preload switch.data matches 3 in switch:game run forceload add -1804 4132
execute if score #preload switch.data matches 3 in switch:game run forceload add -1804 4196

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/rush_the_point_1/preload 3t

