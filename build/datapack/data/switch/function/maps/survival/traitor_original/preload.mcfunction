
#> switch:maps/survival/traitor_original/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/traitor_original/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"traitor_original",area:"2028 2013 2156 2141",camera:"2066 2033"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 2066 2033

execute if score #preload switch.data matches 0 in switch:game run forceload add 2092 2077
execute if score #preload switch.data matches 1 in switch:game run forceload add 2060 2045
execute if score #preload switch.data matches 1 in switch:game run forceload add 2060 2109
execute if score #preload switch.data matches 1 in switch:game run forceload add 2124 2045
execute if score #preload switch.data matches 1 in switch:game run forceload add 2124 2109
execute if score #preload switch.data matches 2 in switch:game run forceload add 2028 2013
execute if score #preload switch.data matches 2 in switch:game run forceload add 2028 2077
execute if score #preload switch.data matches 2 in switch:game run forceload add 2028 2141
execute if score #preload switch.data matches 2 in switch:game run forceload add 2092 2013
execute if score #preload switch.data matches 2 in switch:game run forceload add 2092 2141
execute if score #preload switch.data matches 2 in switch:game run forceload add 2156 2013
execute if score #preload switch.data matches 2 in switch:game run forceload add 2156 2077
execute if score #preload switch.data matches 2 in switch:game run forceload add 2156 2141

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/traitor_original/preload 3t

