
#> switch:maps/survival/flamingosaurus_mariokart/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/flamingosaurus_mariokart/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"flamingosaurus_mariokart",area:"6576 -5450 6768 -5258",camera:"6555 -5580"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6555 -5580

execute if score #preload switch.data matches 0 in switch:game run forceload add 6672 -5354
execute if score #preload switch.data matches 1 in switch:game run forceload add 6640 -5386
execute if score #preload switch.data matches 1 in switch:game run forceload add 6640 -5322
execute if score #preload switch.data matches 1 in switch:game run forceload add 6704 -5386
execute if score #preload switch.data matches 1 in switch:game run forceload add 6704 -5322
execute if score #preload switch.data matches 2 in switch:game run forceload add 6608 -5418
execute if score #preload switch.data matches 2 in switch:game run forceload add 6608 -5354
execute if score #preload switch.data matches 2 in switch:game run forceload add 6608 -5290
execute if score #preload switch.data matches 2 in switch:game run forceload add 6672 -5418
execute if score #preload switch.data matches 2 in switch:game run forceload add 6672 -5290
execute if score #preload switch.data matches 2 in switch:game run forceload add 6736 -5418
execute if score #preload switch.data matches 2 in switch:game run forceload add 6736 -5354
execute if score #preload switch.data matches 2 in switch:game run forceload add 6736 -5290
execute if score #preload switch.data matches 3 in switch:game run forceload add 6576 -5450
execute if score #preload switch.data matches 3 in switch:game run forceload add 6576 -5386
execute if score #preload switch.data matches 3 in switch:game run forceload add 6576 -5322
execute if score #preload switch.data matches 3 in switch:game run forceload add 6576 -5258
execute if score #preload switch.data matches 3 in switch:game run forceload add 6640 -5450
execute if score #preload switch.data matches 3 in switch:game run forceload add 6640 -5258
execute if score #preload switch.data matches 3 in switch:game run forceload add 6704 -5450
execute if score #preload switch.data matches 3 in switch:game run forceload add 6704 -5258
execute if score #preload switch.data matches 3 in switch:game run forceload add 6768 -5450
execute if score #preload switch.data matches 3 in switch:game run forceload add 6768 -5386
execute if score #preload switch.data matches 3 in switch:game run forceload add 6768 -5322
execute if score #preload switch.data matches 3 in switch:game run forceload add 6768 -5258

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/flamingosaurus_mariokart/preload 3t

