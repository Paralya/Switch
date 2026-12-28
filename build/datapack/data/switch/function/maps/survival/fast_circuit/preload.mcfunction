
#> switch:maps/survival/fast_circuit/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/fast_circuit/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"fast_circuit",area:"6722 -5822 6786 -5758",camera:"6735 -5839"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6735 -5839

execute if score #preload switch.data matches 0 in switch:game run forceload add 6754 -5790
execute if score #preload switch.data matches 1 in switch:game run forceload add 6722 -5822
execute if score #preload switch.data matches 1 in switch:game run forceload add 6722 -5758
execute if score #preload switch.data matches 1 in switch:game run forceload add 6786 -5822
execute if score #preload switch.data matches 1 in switch:game run forceload add 6786 -5758

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/fast_circuit/preload 3t

