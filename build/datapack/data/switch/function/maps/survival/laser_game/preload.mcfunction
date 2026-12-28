
#> switch:maps/survival/laser_game/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/laser_game/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"laser_game",area:"2026 -1974 2026 -1974",camera:"2017 -1982"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 2017 -1982

execute if score #preload switch.data matches 0 in switch:game run forceload add 2026 -1974

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/laser_game/preload 3t

