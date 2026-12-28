
#> switch:maps/survival/friends_pvpbox_end/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/friends_pvpbox_end/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"friends_pvpbox_end",area:"13 4013 77 4077",camera:"42 4065"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 42 4065

execute if score #preload switch.data matches 0 in switch:game run forceload add 45 4045
execute if score #preload switch.data matches 1 in switch:game run forceload add 13 4013
execute if score #preload switch.data matches 1 in switch:game run forceload add 13 4077
execute if score #preload switch.data matches 1 in switch:game run forceload add 77 4013
execute if score #preload switch.data matches 1 in switch:game run forceload add 77 4077

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/friends_pvpbox_end/preload 3t

