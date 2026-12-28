
#> switch:maps/survival/even_old_japan/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/even_old_japan/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"even_old_japan",area:"12018 -11982 12082 -11918",camera:"12054 -11979"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 12054 -11979

execute if score #preload switch.data matches 0 in switch:game run forceload add 12050 -11950
execute if score #preload switch.data matches 1 in switch:game run forceload add 12018 -11982
execute if score #preload switch.data matches 1 in switch:game run forceload add 12018 -11918
execute if score #preload switch.data matches 1 in switch:game run forceload add 12082 -11982
execute if score #preload switch.data matches 1 in switch:game run forceload add 12082 -11918

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/even_old_japan/preload 3t

