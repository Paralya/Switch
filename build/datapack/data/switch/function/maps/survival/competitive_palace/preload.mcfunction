
#> switch:maps/survival/competitive_palace/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/competitive_palace/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"competitive_palace",area:"-59 -2067 69 -1939",camera:"0 -1946"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 0 -1946

execute if score #preload switch.data matches 0 in switch:game run forceload add 5 -2003
execute if score #preload switch.data matches 1 in switch:game run forceload add -27 -2035
execute if score #preload switch.data matches 1 in switch:game run forceload add -27 -1971
execute if score #preload switch.data matches 1 in switch:game run forceload add 37 -2035
execute if score #preload switch.data matches 1 in switch:game run forceload add 37 -1971
execute if score #preload switch.data matches 2 in switch:game run forceload add -59 -2067
execute if score #preload switch.data matches 2 in switch:game run forceload add -59 -2003
execute if score #preload switch.data matches 2 in switch:game run forceload add -59 -1939
execute if score #preload switch.data matches 2 in switch:game run forceload add 5 -2067
execute if score #preload switch.data matches 2 in switch:game run forceload add 5 -1939
execute if score #preload switch.data matches 2 in switch:game run forceload add 69 -2067
execute if score #preload switch.data matches 2 in switch:game run forceload add 69 -2003
execute if score #preload switch.data matches 2 in switch:game run forceload add 69 -1939

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/competitive_palace/preload 3t

