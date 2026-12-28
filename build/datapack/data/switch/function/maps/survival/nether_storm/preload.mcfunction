
#> switch:maps/survival/nether_storm/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/nether_storm/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"nether_storm",area:"10023 4005 10087 4069",camera:"10018 4025"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10018 4025

execute if score #preload switch.data matches 0 in switch:game run forceload add 10055 4037
execute if score #preload switch.data matches 1 in switch:game run forceload add 10023 4005
execute if score #preload switch.data matches 1 in switch:game run forceload add 10023 4069
execute if score #preload switch.data matches 1 in switch:game run forceload add 10087 4005
execute if score #preload switch.data matches 1 in switch:game run forceload add 10087 4069

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/nether_storm/preload 3t

