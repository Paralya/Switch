
#> switch:maps/survival/baby_park/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/baby_park/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"baby_park",area:"-3929 31 -3801 159",camera:"-3848 103"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -3848 103

execute if score #preload switch.data matches 0 in switch:game run forceload add -3865 95
execute if score #preload switch.data matches 1 in switch:game run forceload add -3897 63
execute if score #preload switch.data matches 1 in switch:game run forceload add -3897 127
execute if score #preload switch.data matches 1 in switch:game run forceload add -3833 63
execute if score #preload switch.data matches 1 in switch:game run forceload add -3833 127
execute if score #preload switch.data matches 2 in switch:game run forceload add -3929 31
execute if score #preload switch.data matches 2 in switch:game run forceload add -3929 95
execute if score #preload switch.data matches 2 in switch:game run forceload add -3929 159
execute if score #preload switch.data matches 2 in switch:game run forceload add -3865 31
execute if score #preload switch.data matches 2 in switch:game run forceload add -3865 159
execute if score #preload switch.data matches 2 in switch:game run forceload add -3801 31
execute if score #preload switch.data matches 2 in switch:game run forceload add -3801 95
execute if score #preload switch.data matches 2 in switch:game run forceload add -3801 159

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/baby_park/preload 3t

