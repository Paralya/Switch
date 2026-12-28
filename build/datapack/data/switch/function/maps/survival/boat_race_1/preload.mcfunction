
#> switch:maps/survival/boat_race_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/boat_race_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"boat_race_1",area:"75 -3967 267 -3775",camera:"244 -3945"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 244 -3945

execute if score #preload switch.data matches 0 in switch:game run forceload add 171 -3871
execute if score #preload switch.data matches 1 in switch:game run forceload add 139 -3903
execute if score #preload switch.data matches 1 in switch:game run forceload add 139 -3839
execute if score #preload switch.data matches 1 in switch:game run forceload add 203 -3903
execute if score #preload switch.data matches 1 in switch:game run forceload add 203 -3839
execute if score #preload switch.data matches 2 in switch:game run forceload add 107 -3935
execute if score #preload switch.data matches 2 in switch:game run forceload add 107 -3871
execute if score #preload switch.data matches 2 in switch:game run forceload add 107 -3807
execute if score #preload switch.data matches 2 in switch:game run forceload add 171 -3935
execute if score #preload switch.data matches 2 in switch:game run forceload add 171 -3807
execute if score #preload switch.data matches 2 in switch:game run forceload add 235 -3935
execute if score #preload switch.data matches 2 in switch:game run forceload add 235 -3871
execute if score #preload switch.data matches 2 in switch:game run forceload add 235 -3807
execute if score #preload switch.data matches 3 in switch:game run forceload add 75 -3967
execute if score #preload switch.data matches 3 in switch:game run forceload add 75 -3903
execute if score #preload switch.data matches 3 in switch:game run forceload add 75 -3839
execute if score #preload switch.data matches 3 in switch:game run forceload add 75 -3775
execute if score #preload switch.data matches 3 in switch:game run forceload add 139 -3967
execute if score #preload switch.data matches 3 in switch:game run forceload add 139 -3775
execute if score #preload switch.data matches 3 in switch:game run forceload add 203 -3967
execute if score #preload switch.data matches 3 in switch:game run forceload add 203 -3775
execute if score #preload switch.data matches 3 in switch:game run forceload add 267 -3967
execute if score #preload switch.data matches 3 in switch:game run forceload add 267 -3903
execute if score #preload switch.data matches 3 in switch:game run forceload add 267 -3839
execute if score #preload switch.data matches 3 in switch:game run forceload add 267 -3775

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/boat_race_1/preload 3t

