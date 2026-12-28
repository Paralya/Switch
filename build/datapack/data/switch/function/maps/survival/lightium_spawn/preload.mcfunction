
#> switch:maps/survival/lightium_spawn/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/lightium_spawn/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"lightium_spawn",area:"-9967 -1967 -9903 -1903",camera:"-9927 -1946"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -9927 -1946

execute if score #preload switch.data matches 0 in switch:game run forceload add -9935 -1935
execute if score #preload switch.data matches 1 in switch:game run forceload add -9967 -1967
execute if score #preload switch.data matches 1 in switch:game run forceload add -9967 -1903
execute if score #preload switch.data matches 1 in switch:game run forceload add -9903 -1967
execute if score #preload switch.data matches 1 in switch:game run forceload add -9903 -1903

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/lightium_spawn/preload 3t

