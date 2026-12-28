
#> switch:maps/survival/survival_boat/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/survival_boat/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"survival_boat",area:"-7969 6019 -7905 6083",camera:"-7971 6042"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -7971 6042

execute if score #preload switch.data matches 0 in switch:game run forceload add -7937 6051
execute if score #preload switch.data matches 1 in switch:game run forceload add -7969 6019
execute if score #preload switch.data matches 1 in switch:game run forceload add -7969 6083
execute if score #preload switch.data matches 1 in switch:game run forceload add -7905 6019
execute if score #preload switch.data matches 1 in switch:game run forceload add -7905 6083

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/survival_boat/preload 3t

