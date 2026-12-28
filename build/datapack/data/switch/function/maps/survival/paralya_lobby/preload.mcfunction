
#> switch:maps/survival/paralya_lobby/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/paralya_lobby/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"paralya_lobby",area:"-9996 -5996 -9804 -5804",camera:"-9858 -5864"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -9858 -5864

execute if score #preload switch.data matches 0 in switch:game run forceload add -9900 -5900
execute if score #preload switch.data matches 1 in switch:game run forceload add -9932 -5932
execute if score #preload switch.data matches 1 in switch:game run forceload add -9932 -5868
execute if score #preload switch.data matches 1 in switch:game run forceload add -9868 -5932
execute if score #preload switch.data matches 1 in switch:game run forceload add -9868 -5868
execute if score #preload switch.data matches 2 in switch:game run forceload add -9964 -5964
execute if score #preload switch.data matches 2 in switch:game run forceload add -9964 -5900
execute if score #preload switch.data matches 2 in switch:game run forceload add -9964 -5836
execute if score #preload switch.data matches 2 in switch:game run forceload add -9900 -5964
execute if score #preload switch.data matches 2 in switch:game run forceload add -9900 -5836
execute if score #preload switch.data matches 2 in switch:game run forceload add -9836 -5964
execute if score #preload switch.data matches 2 in switch:game run forceload add -9836 -5900
execute if score #preload switch.data matches 2 in switch:game run forceload add -9836 -5836
execute if score #preload switch.data matches 3 in switch:game run forceload add -9996 -5996
execute if score #preload switch.data matches 3 in switch:game run forceload add -9996 -5932
execute if score #preload switch.data matches 3 in switch:game run forceload add -9996 -5868
execute if score #preload switch.data matches 3 in switch:game run forceload add -9996 -5804
execute if score #preload switch.data matches 3 in switch:game run forceload add -9932 -5996
execute if score #preload switch.data matches 3 in switch:game run forceload add -9932 -5804
execute if score #preload switch.data matches 3 in switch:game run forceload add -9868 -5996
execute if score #preload switch.data matches 3 in switch:game run forceload add -9868 -5804
execute if score #preload switch.data matches 3 in switch:game run forceload add -9804 -5996
execute if score #preload switch.data matches 3 in switch:game run forceload add -9804 -5932
execute if score #preload switch.data matches 3 in switch:game run forceload add -9804 -5868
execute if score #preload switch.data matches 3 in switch:game run forceload add -9804 -5804

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/paralya_lobby/preload 3t

