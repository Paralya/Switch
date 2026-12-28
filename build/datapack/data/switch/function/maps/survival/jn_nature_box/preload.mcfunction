
#> switch:maps/survival/jn_nature_box/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/jn_nature_box/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"jn_nature_box",area:"32 10003 160 10131",camera:"29 10024"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 29 10024

execute if score #preload switch.data matches 0 in switch:game run forceload add 96 10067
execute if score #preload switch.data matches 1 in switch:game run forceload add 64 10035
execute if score #preload switch.data matches 1 in switch:game run forceload add 64 10099
execute if score #preload switch.data matches 1 in switch:game run forceload add 128 10035
execute if score #preload switch.data matches 1 in switch:game run forceload add 128 10099
execute if score #preload switch.data matches 2 in switch:game run forceload add 32 10003
execute if score #preload switch.data matches 2 in switch:game run forceload add 32 10067
execute if score #preload switch.data matches 2 in switch:game run forceload add 32 10131
execute if score #preload switch.data matches 2 in switch:game run forceload add 96 10003
execute if score #preload switch.data matches 2 in switch:game run forceload add 96 10131
execute if score #preload switch.data matches 2 in switch:game run forceload add 160 10003
execute if score #preload switch.data matches 2 in switch:game run forceload add 160 10067
execute if score #preload switch.data matches 2 in switch:game run forceload add 160 10131

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/jn_nature_box/preload 3t

