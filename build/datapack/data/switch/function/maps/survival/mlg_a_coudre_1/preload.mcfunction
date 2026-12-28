
#> switch:maps/survival/mlg_a_coudre_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/mlg_a_coudre_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"mlg_a_coudre_1",area:"6005 -1987 6069 -1923",camera:"6089 -1937"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6089 -1937

execute if score #preload switch.data matches 0 in switch:game run forceload add 6037 -1955
execute if score #preload switch.data matches 1 in switch:game run forceload add 6005 -1987
execute if score #preload switch.data matches 1 in switch:game run forceload add 6005 -1923
execute if score #preload switch.data matches 1 in switch:game run forceload add 6069 -1987
execute if score #preload switch.data matches 1 in switch:game run forceload add 6069 -1923

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/mlg_a_coudre_1/preload 3t

