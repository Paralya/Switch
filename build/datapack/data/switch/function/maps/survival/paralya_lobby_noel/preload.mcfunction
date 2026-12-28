
#> switch:maps/survival/paralya_lobby_noel/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/paralya_lobby_noel/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"paralya_lobby_noel",area:"-1996 6004 -1804 6196",camera:"-1847 6096"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -1847 6096

execute if score #preload switch.data matches 0 in switch:game run forceload add -1900 6100
execute if score #preload switch.data matches 1 in switch:game run forceload add -1932 6068
execute if score #preload switch.data matches 1 in switch:game run forceload add -1932 6132
execute if score #preload switch.data matches 1 in switch:game run forceload add -1868 6068
execute if score #preload switch.data matches 1 in switch:game run forceload add -1868 6132
execute if score #preload switch.data matches 2 in switch:game run forceload add -1964 6036
execute if score #preload switch.data matches 2 in switch:game run forceload add -1964 6100
execute if score #preload switch.data matches 2 in switch:game run forceload add -1964 6164
execute if score #preload switch.data matches 2 in switch:game run forceload add -1900 6036
execute if score #preload switch.data matches 2 in switch:game run forceload add -1900 6164
execute if score #preload switch.data matches 2 in switch:game run forceload add -1836 6036
execute if score #preload switch.data matches 2 in switch:game run forceload add -1836 6100
execute if score #preload switch.data matches 2 in switch:game run forceload add -1836 6164
execute if score #preload switch.data matches 3 in switch:game run forceload add -1996 6004
execute if score #preload switch.data matches 3 in switch:game run forceload add -1996 6068
execute if score #preload switch.data matches 3 in switch:game run forceload add -1996 6132
execute if score #preload switch.data matches 3 in switch:game run forceload add -1996 6196
execute if score #preload switch.data matches 3 in switch:game run forceload add -1932 6004
execute if score #preload switch.data matches 3 in switch:game run forceload add -1932 6196
execute if score #preload switch.data matches 3 in switch:game run forceload add -1868 6004
execute if score #preload switch.data matches 3 in switch:game run forceload add -1868 6196
execute if score #preload switch.data matches 3 in switch:game run forceload add -1804 6004
execute if score #preload switch.data matches 3 in switch:game run forceload add -1804 6068
execute if score #preload switch.data matches 3 in switch:game run forceload add -1804 6132
execute if score #preload switch.data matches 3 in switch:game run forceload add -1804 6196

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/paralya_lobby_noel/preload 3t

