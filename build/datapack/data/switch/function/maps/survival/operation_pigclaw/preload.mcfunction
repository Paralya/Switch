
#> switch:maps/survival/operation_pigclaw/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/operation_pigclaw/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"operation_pigclaw",area:"6160 6160 6352 6352",camera:"6241 6413"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6241 6413

execute if score #preload switch.data matches 0 in switch:game run forceload add 6256 6256
execute if score #preload switch.data matches 1 in switch:game run forceload add 6224 6224
execute if score #preload switch.data matches 1 in switch:game run forceload add 6224 6288
execute if score #preload switch.data matches 1 in switch:game run forceload add 6288 6224
execute if score #preload switch.data matches 1 in switch:game run forceload add 6288 6288
execute if score #preload switch.data matches 2 in switch:game run forceload add 6192 6192
execute if score #preload switch.data matches 2 in switch:game run forceload add 6192 6256
execute if score #preload switch.data matches 2 in switch:game run forceload add 6192 6320
execute if score #preload switch.data matches 2 in switch:game run forceload add 6256 6192
execute if score #preload switch.data matches 2 in switch:game run forceload add 6256 6320
execute if score #preload switch.data matches 2 in switch:game run forceload add 6320 6192
execute if score #preload switch.data matches 2 in switch:game run forceload add 6320 6256
execute if score #preload switch.data matches 2 in switch:game run forceload add 6320 6320
execute if score #preload switch.data matches 3 in switch:game run forceload add 6160 6160
execute if score #preload switch.data matches 3 in switch:game run forceload add 6160 6224
execute if score #preload switch.data matches 3 in switch:game run forceload add 6160 6288
execute if score #preload switch.data matches 3 in switch:game run forceload add 6160 6352
execute if score #preload switch.data matches 3 in switch:game run forceload add 6224 6160
execute if score #preload switch.data matches 3 in switch:game run forceload add 6224 6352
execute if score #preload switch.data matches 3 in switch:game run forceload add 6288 6160
execute if score #preload switch.data matches 3 in switch:game run forceload add 6288 6352
execute if score #preload switch.data matches 3 in switch:game run forceload add 6352 6160
execute if score #preload switch.data matches 3 in switch:game run forceload add 6352 6224
execute if score #preload switch.data matches 3 in switch:game run forceload add 6352 6288
execute if score #preload switch.data matches 3 in switch:game run forceload add 6352 6352

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/operation_pigclaw/preload 3t

