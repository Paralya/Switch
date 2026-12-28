
#> switch:maps/survival/snow_travel/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/snow_travel/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"snow_travel",area:"-5992 -3993 -5800 -3801",camera:"-5877 -3874"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -5877 -3874

execute if score #preload switch.data matches 0 in switch:game run forceload add -5896 -3897
execute if score #preload switch.data matches 1 in switch:game run forceload add -5928 -3929
execute if score #preload switch.data matches 1 in switch:game run forceload add -5928 -3865
execute if score #preload switch.data matches 1 in switch:game run forceload add -5864 -3929
execute if score #preload switch.data matches 1 in switch:game run forceload add -5864 -3865
execute if score #preload switch.data matches 2 in switch:game run forceload add -5960 -3961
execute if score #preload switch.data matches 2 in switch:game run forceload add -5960 -3897
execute if score #preload switch.data matches 2 in switch:game run forceload add -5960 -3833
execute if score #preload switch.data matches 2 in switch:game run forceload add -5896 -3961
execute if score #preload switch.data matches 2 in switch:game run forceload add -5896 -3833
execute if score #preload switch.data matches 2 in switch:game run forceload add -5832 -3961
execute if score #preload switch.data matches 2 in switch:game run forceload add -5832 -3897
execute if score #preload switch.data matches 2 in switch:game run forceload add -5832 -3833
execute if score #preload switch.data matches 3 in switch:game run forceload add -5992 -3993
execute if score #preload switch.data matches 3 in switch:game run forceload add -5992 -3929
execute if score #preload switch.data matches 3 in switch:game run forceload add -5992 -3865
execute if score #preload switch.data matches 3 in switch:game run forceload add -5992 -3801
execute if score #preload switch.data matches 3 in switch:game run forceload add -5928 -3993
execute if score #preload switch.data matches 3 in switch:game run forceload add -5928 -3801
execute if score #preload switch.data matches 3 in switch:game run forceload add -5864 -3993
execute if score #preload switch.data matches 3 in switch:game run forceload add -5864 -3801
execute if score #preload switch.data matches 3 in switch:game run forceload add -5800 -3993
execute if score #preload switch.data matches 3 in switch:game run forceload add -5800 -3929
execute if score #preload switch.data matches 3 in switch:game run forceload add -5800 -3865
execute if score #preload switch.data matches 3 in switch:game run forceload add -5800 -3801

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/snow_travel/preload 3t

