
#> switch:maps/survival/airship_fortress/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/airship_fortress/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"airship_fortress",area:"7192 -5113 7320 -4985",camera:"7211 -5008"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 7211 -5008

execute if score #preload switch.data matches 0 in switch:game run forceload add 7256 -5049
execute if score #preload switch.data matches 1 in switch:game run forceload add 7224 -5081
execute if score #preload switch.data matches 1 in switch:game run forceload add 7224 -5017
execute if score #preload switch.data matches 1 in switch:game run forceload add 7288 -5081
execute if score #preload switch.data matches 1 in switch:game run forceload add 7288 -5017
execute if score #preload switch.data matches 2 in switch:game run forceload add 7192 -5113
execute if score #preload switch.data matches 2 in switch:game run forceload add 7192 -5049
execute if score #preload switch.data matches 2 in switch:game run forceload add 7192 -4985
execute if score #preload switch.data matches 2 in switch:game run forceload add 7256 -5113
execute if score #preload switch.data matches 2 in switch:game run forceload add 7256 -4985
execute if score #preload switch.data matches 2 in switch:game run forceload add 7320 -5113
execute if score #preload switch.data matches 2 in switch:game run forceload add 7320 -5049
execute if score #preload switch.data matches 2 in switch:game run forceload add 7320 -4985

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/airship_fortress/preload 3t

