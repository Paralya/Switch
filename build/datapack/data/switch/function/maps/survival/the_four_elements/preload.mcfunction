
#> switch:maps/survival/the_four_elements/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/the_four_elements/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"the_four_elements",area:"10018 -7981 10082 -7917",camera:"10089 -7992"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10089 -7992

execute if score #preload switch.data matches 0 in switch:game run forceload add 10050 -7949
execute if score #preload switch.data matches 1 in switch:game run forceload add 10018 -7981
execute if score #preload switch.data matches 1 in switch:game run forceload add 10018 -7917
execute if score #preload switch.data matches 1 in switch:game run forceload add 10082 -7981
execute if score #preload switch.data matches 1 in switch:game run forceload add 10082 -7917

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/the_four_elements/preload 3t

