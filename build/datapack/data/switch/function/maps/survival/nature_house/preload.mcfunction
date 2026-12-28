
#> switch:maps/survival/nature_house/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/nature_house/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"nature_house",area:"-7998 4002 -7934 4066",camera:"-7976 4051"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -7976 4051

execute if score #preload switch.data matches 0 in switch:game run forceload add -7966 4034
execute if score #preload switch.data matches 1 in switch:game run forceload add -7998 4002
execute if score #preload switch.data matches 1 in switch:game run forceload add -7998 4066
execute if score #preload switch.data matches 1 in switch:game run forceload add -7934 4002
execute if score #preload switch.data matches 1 in switch:game run forceload add -7934 4066

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/nature_house/preload 3t

