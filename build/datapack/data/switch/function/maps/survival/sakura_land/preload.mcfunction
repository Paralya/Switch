
#> switch:maps/survival/sakura_land/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/sakura_land/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"sakura_land",area:"6411 -5368 6603 -5176",camera:"6508 -5303"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6508 -5303

execute if score #preload switch.data matches 0 in switch:game run forceload add 6507 -5272
execute if score #preload switch.data matches 1 in switch:game run forceload add 6475 -5304
execute if score #preload switch.data matches 1 in switch:game run forceload add 6475 -5240
execute if score #preload switch.data matches 1 in switch:game run forceload add 6539 -5304
execute if score #preload switch.data matches 1 in switch:game run forceload add 6539 -5240
execute if score #preload switch.data matches 2 in switch:game run forceload add 6443 -5336
execute if score #preload switch.data matches 2 in switch:game run forceload add 6443 -5272
execute if score #preload switch.data matches 2 in switch:game run forceload add 6443 -5208
execute if score #preload switch.data matches 2 in switch:game run forceload add 6507 -5336
execute if score #preload switch.data matches 2 in switch:game run forceload add 6507 -5208
execute if score #preload switch.data matches 2 in switch:game run forceload add 6571 -5336
execute if score #preload switch.data matches 2 in switch:game run forceload add 6571 -5272
execute if score #preload switch.data matches 2 in switch:game run forceload add 6571 -5208
execute if score #preload switch.data matches 3 in switch:game run forceload add 6411 -5368
execute if score #preload switch.data matches 3 in switch:game run forceload add 6411 -5304
execute if score #preload switch.data matches 3 in switch:game run forceload add 6411 -5240
execute if score #preload switch.data matches 3 in switch:game run forceload add 6411 -5176
execute if score #preload switch.data matches 3 in switch:game run forceload add 6475 -5368
execute if score #preload switch.data matches 3 in switch:game run forceload add 6475 -5176
execute if score #preload switch.data matches 3 in switch:game run forceload add 6539 -5368
execute if score #preload switch.data matches 3 in switch:game run forceload add 6539 -5176
execute if score #preload switch.data matches 3 in switch:game run forceload add 6603 -5368
execute if score #preload switch.data matches 3 in switch:game run forceload add 6603 -5304
execute if score #preload switch.data matches 3 in switch:game run forceload add 6603 -5240
execute if score #preload switch.data matches 3 in switch:game run forceload add 6603 -5176

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/sakura_land/preload 3t

