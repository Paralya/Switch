
#> switch:maps/survival/stardust_boss_zone_nether/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/stardust_boss_zone_nether/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"stardust_boss_zone_nether",area:"-5998 -9981 -5870 -9853",camera:"-5972 -9870"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -5972 -9870

execute if score #preload switch.data matches 0 in switch:game run forceload add -5934 -9917
execute if score #preload switch.data matches 1 in switch:game run forceload add -5966 -9949
execute if score #preload switch.data matches 1 in switch:game run forceload add -5966 -9885
execute if score #preload switch.data matches 1 in switch:game run forceload add -5902 -9949
execute if score #preload switch.data matches 1 in switch:game run forceload add -5902 -9885
execute if score #preload switch.data matches 2 in switch:game run forceload add -5998 -9981
execute if score #preload switch.data matches 2 in switch:game run forceload add -5998 -9917
execute if score #preload switch.data matches 2 in switch:game run forceload add -5998 -9853
execute if score #preload switch.data matches 2 in switch:game run forceload add -5934 -9981
execute if score #preload switch.data matches 2 in switch:game run forceload add -5934 -9853
execute if score #preload switch.data matches 2 in switch:game run forceload add -5870 -9981
execute if score #preload switch.data matches 2 in switch:game run forceload add -5870 -9917
execute if score #preload switch.data matches 2 in switch:game run forceload add -5870 -9853

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/stardust_boss_zone_nether/preload 3t

