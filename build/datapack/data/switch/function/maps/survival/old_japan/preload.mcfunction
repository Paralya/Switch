
#> switch:maps/survival/old_japan/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/old_japan/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"old_japan",area:"-5982 2018 -5918 2082",camera:"-5943 2078"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -5943 2078

execute if score #preload switch.data matches 0 in switch:game run forceload add -5950 2050
execute if score #preload switch.data matches 1 in switch:game run forceload add -5982 2018
execute if score #preload switch.data matches 1 in switch:game run forceload add -5982 2082
execute if score #preload switch.data matches 1 in switch:game run forceload add -5918 2018
execute if score #preload switch.data matches 1 in switch:game run forceload add -5918 2082

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/old_japan/preload 3t

