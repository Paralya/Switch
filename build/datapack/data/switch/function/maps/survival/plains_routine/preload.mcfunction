
#> switch:maps/survival/plains_routine/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/plains_routine/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"plains_routine",area:"6709 -5621 6837 -5493",camera:"6707 -5497"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6707 -5497

execute if score #preload switch.data matches 0 in switch:game run forceload add 6773 -5557
execute if score #preload switch.data matches 1 in switch:game run forceload add 6741 -5589
execute if score #preload switch.data matches 1 in switch:game run forceload add 6741 -5525
execute if score #preload switch.data matches 1 in switch:game run forceload add 6805 -5589
execute if score #preload switch.data matches 1 in switch:game run forceload add 6805 -5525
execute if score #preload switch.data matches 2 in switch:game run forceload add 6709 -5621
execute if score #preload switch.data matches 2 in switch:game run forceload add 6709 -5557
execute if score #preload switch.data matches 2 in switch:game run forceload add 6709 -5493
execute if score #preload switch.data matches 2 in switch:game run forceload add 6773 -5621
execute if score #preload switch.data matches 2 in switch:game run forceload add 6773 -5493
execute if score #preload switch.data matches 2 in switch:game run forceload add 6837 -5621
execute if score #preload switch.data matches 2 in switch:game run forceload add 6837 -5557
execute if score #preload switch.data matches 2 in switch:game run forceload add 6837 -5493

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/plains_routine/preload 3t

