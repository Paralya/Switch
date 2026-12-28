
#> switch:maps/survival/stardust_pvp_zone/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/stardust_pvp_zone/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"stardust_pvp_zone",area:"-3950 -9939 -3758 -9747",camera:"-3887 -9799"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -3887 -9799

execute if score #preload switch.data matches 0 in switch:game run forceload add -3854 -9843
execute if score #preload switch.data matches 1 in switch:game run forceload add -3886 -9875
execute if score #preload switch.data matches 1 in switch:game run forceload add -3886 -9811
execute if score #preload switch.data matches 1 in switch:game run forceload add -3822 -9875
execute if score #preload switch.data matches 1 in switch:game run forceload add -3822 -9811
execute if score #preload switch.data matches 2 in switch:game run forceload add -3918 -9907
execute if score #preload switch.data matches 2 in switch:game run forceload add -3918 -9843
execute if score #preload switch.data matches 2 in switch:game run forceload add -3918 -9779
execute if score #preload switch.data matches 2 in switch:game run forceload add -3854 -9907
execute if score #preload switch.data matches 2 in switch:game run forceload add -3854 -9779
execute if score #preload switch.data matches 2 in switch:game run forceload add -3790 -9907
execute if score #preload switch.data matches 2 in switch:game run forceload add -3790 -9843
execute if score #preload switch.data matches 2 in switch:game run forceload add -3790 -9779
execute if score #preload switch.data matches 3 in switch:game run forceload add -3950 -9939
execute if score #preload switch.data matches 3 in switch:game run forceload add -3950 -9875
execute if score #preload switch.data matches 3 in switch:game run forceload add -3950 -9811
execute if score #preload switch.data matches 3 in switch:game run forceload add -3950 -9747
execute if score #preload switch.data matches 3 in switch:game run forceload add -3886 -9939
execute if score #preload switch.data matches 3 in switch:game run forceload add -3886 -9747
execute if score #preload switch.data matches 3 in switch:game run forceload add -3822 -9939
execute if score #preload switch.data matches 3 in switch:game run forceload add -3822 -9747
execute if score #preload switch.data matches 3 in switch:game run forceload add -3758 -9939
execute if score #preload switch.data matches 3 in switch:game run forceload add -3758 -9875
execute if score #preload switch.data matches 3 in switch:game run forceload add -3758 -9811
execute if score #preload switch.data matches 3 in switch:game run forceload add -3758 -9747

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/stardust_pvp_zone/preload 3t

