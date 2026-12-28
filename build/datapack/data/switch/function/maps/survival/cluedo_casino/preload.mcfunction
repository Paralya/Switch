
#> switch:maps/survival/cluedo_casino/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/cluedo_casino/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"cluedo_casino",area:"6005 -11997 6069 -11933",camera:"6037 -11985"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6037 -11985

execute if score #preload switch.data matches 0 in switch:game run forceload add 6037 -11965
execute if score #preload switch.data matches 1 in switch:game run forceload add 6005 -11997
execute if score #preload switch.data matches 1 in switch:game run forceload add 6005 -11933
execute if score #preload switch.data matches 1 in switch:game run forceload add 6069 -11997
execute if score #preload switch.data matches 1 in switch:game run forceload add 6069 -11933

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/cluedo_casino/preload 3t

