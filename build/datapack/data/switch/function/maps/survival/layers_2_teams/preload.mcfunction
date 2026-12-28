
#> switch:maps/survival/layers_2_teams/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/layers_2_teams/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"layers_2_teams",area:"18 -5969 18 -5969",camera:"-10 -5921"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -10 -5921

execute if score #preload switch.data matches 0 in switch:game run forceload add 18 -5969

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/layers_2_teams/preload 3t

