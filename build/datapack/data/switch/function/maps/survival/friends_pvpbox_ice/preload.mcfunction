
#> switch:maps/survival/friends_pvpbox_ice/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/friends_pvpbox_ice/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"friends_pvpbox_ice",area:"4000 4000 4064 4064",camera:"4012 4043"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 4012 4043

execute if score #preload switch.data matches 0 in switch:game run forceload add 4032 4032
execute if score #preload switch.data matches 1 in switch:game run forceload add 4000 4000
execute if score #preload switch.data matches 1 in switch:game run forceload add 4000 4064
execute if score #preload switch.data matches 1 in switch:game run forceload add 4064 4000
execute if score #preload switch.data matches 1 in switch:game run forceload add 4064 4064

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/friends_pvpbox_ice/preload 3t

