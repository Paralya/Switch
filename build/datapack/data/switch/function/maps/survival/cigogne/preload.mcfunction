
#> switch:maps/survival/cigogne/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/cigogne/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"cigogne",area:"8022 10022 8086 10086",camera:"8027 10071"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 8027 10071

execute if score #preload switch.data matches 0 in switch:game run forceload add 8054 10054
execute if score #preload switch.data matches 1 in switch:game run forceload add 8022 10022
execute if score #preload switch.data matches 1 in switch:game run forceload add 8022 10086
execute if score #preload switch.data matches 1 in switch:game run forceload add 8086 10022
execute if score #preload switch.data matches 1 in switch:game run forceload add 8086 10086

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/cigogne/preload 3t

