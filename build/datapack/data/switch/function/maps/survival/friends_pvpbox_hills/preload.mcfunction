
#> switch:maps/survival/friends_pvpbox_hills/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/friends_pvpbox_hills/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"friends_pvpbox_hills",area:"2013 4013 2077 4077",camera:"2059 4010"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 2059 4010

execute if score #preload switch.data matches 0 in switch:game run forceload add 2045 4045
execute if score #preload switch.data matches 1 in switch:game run forceload add 2013 4013
execute if score #preload switch.data matches 1 in switch:game run forceload add 2013 4077
execute if score #preload switch.data matches 1 in switch:game run forceload add 2077 4013
execute if score #preload switch.data matches 1 in switch:game run forceload add 2077 4077

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/friends_pvpbox_hills/preload 3t

