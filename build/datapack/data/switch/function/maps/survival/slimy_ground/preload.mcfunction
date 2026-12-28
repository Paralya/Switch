
#> switch:maps/survival/slimy_ground/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/slimy_ground/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"slimy_ground",area:"6018 -7982 6082 -7918",camera:"6070 -7994"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6070 -7994

execute if score #preload switch.data matches 0 in switch:game run forceload add 6050 -7950
execute if score #preload switch.data matches 1 in switch:game run forceload add 6018 -7982
execute if score #preload switch.data matches 1 in switch:game run forceload add 6018 -7918
execute if score #preload switch.data matches 1 in switch:game run forceload add 6082 -7982
execute if score #preload switch.data matches 1 in switch:game run forceload add 6082 -7918

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/slimy_ground/preload 3t

