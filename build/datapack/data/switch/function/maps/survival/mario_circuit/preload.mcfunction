
#> switch:maps/survival/mario_circuit/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/mario_circuit/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"mario_circuit",area:"6950 -5853 7078 -5725",camera:"7068 -5837"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 7068 -5837

execute if score #preload switch.data matches 0 in switch:game run forceload add 7014 -5789
execute if score #preload switch.data matches 1 in switch:game run forceload add 6982 -5821
execute if score #preload switch.data matches 1 in switch:game run forceload add 6982 -5757
execute if score #preload switch.data matches 1 in switch:game run forceload add 7046 -5821
execute if score #preload switch.data matches 1 in switch:game run forceload add 7046 -5757
execute if score #preload switch.data matches 2 in switch:game run forceload add 6950 -5853
execute if score #preload switch.data matches 2 in switch:game run forceload add 6950 -5789
execute if score #preload switch.data matches 2 in switch:game run forceload add 6950 -5725
execute if score #preload switch.data matches 2 in switch:game run forceload add 7014 -5853
execute if score #preload switch.data matches 2 in switch:game run forceload add 7014 -5725
execute if score #preload switch.data matches 2 in switch:game run forceload add 7078 -5853
execute if score #preload switch.data matches 2 in switch:game run forceload add 7078 -5789
execute if score #preload switch.data matches 2 in switch:game run forceload add 7078 -5725

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/mario_circuit/preload 3t

