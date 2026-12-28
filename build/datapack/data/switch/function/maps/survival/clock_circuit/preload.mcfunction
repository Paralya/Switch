
#> switch:maps/survival/clock_circuit/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/clock_circuit/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"clock_circuit",area:"6048 -5073 6176 -4945",camera:"6085 -5073"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6085 -5073

execute if score #preload switch.data matches 0 in switch:game run forceload add 6112 -5009
execute if score #preload switch.data matches 1 in switch:game run forceload add 6080 -5041
execute if score #preload switch.data matches 1 in switch:game run forceload add 6080 -4977
execute if score #preload switch.data matches 1 in switch:game run forceload add 6144 -5041
execute if score #preload switch.data matches 1 in switch:game run forceload add 6144 -4977
execute if score #preload switch.data matches 2 in switch:game run forceload add 6048 -5073
execute if score #preload switch.data matches 2 in switch:game run forceload add 6048 -5009
execute if score #preload switch.data matches 2 in switch:game run forceload add 6048 -4945
execute if score #preload switch.data matches 2 in switch:game run forceload add 6112 -5073
execute if score #preload switch.data matches 2 in switch:game run forceload add 6112 -4945
execute if score #preload switch.data matches 2 in switch:game run forceload add 6176 -5073
execute if score #preload switch.data matches 2 in switch:game run forceload add 6176 -5009
execute if score #preload switch.data matches 2 in switch:game run forceload add 6176 -4945

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/clock_circuit/preload 3t

