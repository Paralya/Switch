
#> switch:maps/survival/pillars_of_fortune/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/pillars_of_fortune/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"pillars_of_fortune",area:"10018 -11982 10082 -11918",camera:"10070 -11994"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10070 -11994

execute if score #preload switch.data matches 0 in switch:game run forceload add 10050 -11950
execute if score #preload switch.data matches 1 in switch:game run forceload add 10018 -11982
execute if score #preload switch.data matches 1 in switch:game run forceload add 10018 -11918
execute if score #preload switch.data matches 1 in switch:game run forceload add 10082 -11982
execute if score #preload switch.data matches 1 in switch:game run forceload add 10082 -11918

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/pillars_of_fortune/preload 3t

