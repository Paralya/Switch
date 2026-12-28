
#> switch:maps/survival/layers_4_teams/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/layers_4_teams/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"layers_4_teams",area:"-5982 8031 -5982 8031",camera:"-6010 8079"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -6010 8079

execute if score #preload switch.data matches 0 in switch:game run forceload add -5982 8031

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/layers_4_teams/preload 3t

