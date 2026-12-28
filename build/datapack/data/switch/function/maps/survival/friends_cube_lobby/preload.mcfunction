
#> switch:maps/survival/friends_cube_lobby/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/friends_cube_lobby/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"friends_cube_lobby",area:"-3992 4008 -3928 4072",camera:"-3968 4065"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -3968 4065

execute if score #preload switch.data matches 0 in switch:game run forceload add -3960 4040
execute if score #preload switch.data matches 1 in switch:game run forceload add -3992 4008
execute if score #preload switch.data matches 1 in switch:game run forceload add -3992 4072
execute if score #preload switch.data matches 1 in switch:game run forceload add -3928 4008
execute if score #preload switch.data matches 1 in switch:game run forceload add -3928 4072

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/friends_cube_lobby/preload 3t

