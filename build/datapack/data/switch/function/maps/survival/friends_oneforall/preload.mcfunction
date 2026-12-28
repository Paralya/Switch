
#> switch:maps/survival/friends_oneforall/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/friends_oneforall/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"friends_oneforall",area:"4024 -1976 4024 -1976",camera:"4004 -1991"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 4004 -1991

execute if score #preload switch.data matches 0 in switch:game run forceload add 4024 -1976

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/friends_oneforall/preload 3t

