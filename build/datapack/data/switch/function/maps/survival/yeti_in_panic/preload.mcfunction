
#> switch:maps/survival/yeti_in_panic/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/yeti_in_panic/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"yeti_in_panic",area:"4006 -11997 4070 -11933",camera:"4003 -11947"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 4003 -11947

execute if score #preload switch.data matches 0 in switch:game run forceload add 4038 -11965
execute if score #preload switch.data matches 1 in switch:game run forceload add 4006 -11997
execute if score #preload switch.data matches 1 in switch:game run forceload add 4006 -11933
execute if score #preload switch.data matches 1 in switch:game run forceload add 4070 -11997
execute if score #preload switch.data matches 1 in switch:game run forceload add 4070 -11933

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/yeti_in_panic/preload 3t

