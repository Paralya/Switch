
#> switch:maps/survival/rainbow_road/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/rainbow_road/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"rainbow_road",area:"-5971 -5963 -5907 -5899",camera:"-5909 -5903"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -5909 -5903

execute if score #preload switch.data matches 0 in switch:game run forceload add -5939 -5931
execute if score #preload switch.data matches 1 in switch:game run forceload add -5971 -5963
execute if score #preload switch.data matches 1 in switch:game run forceload add -5971 -5899
execute if score #preload switch.data matches 1 in switch:game run forceload add -5907 -5963
execute if score #preload switch.data matches 1 in switch:game run forceload add -5907 -5899

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/rainbow_road/preload 3t

