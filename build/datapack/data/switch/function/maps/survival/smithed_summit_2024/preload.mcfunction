
#> switch:maps/survival/smithed_summit_2024/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/smithed_summit_2024/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"smithed_summit_2024",area:"6206 8235 6398 8427",camera:"6272 8353"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6272 8353

execute if score #preload switch.data matches 0 in switch:game run forceload add 6302 8331
execute if score #preload switch.data matches 1 in switch:game run forceload add 6270 8299
execute if score #preload switch.data matches 1 in switch:game run forceload add 6270 8363
execute if score #preload switch.data matches 1 in switch:game run forceload add 6334 8299
execute if score #preload switch.data matches 1 in switch:game run forceload add 6334 8363
execute if score #preload switch.data matches 2 in switch:game run forceload add 6238 8267
execute if score #preload switch.data matches 2 in switch:game run forceload add 6238 8331
execute if score #preload switch.data matches 2 in switch:game run forceload add 6238 8395
execute if score #preload switch.data matches 2 in switch:game run forceload add 6302 8267
execute if score #preload switch.data matches 2 in switch:game run forceload add 6302 8395
execute if score #preload switch.data matches 2 in switch:game run forceload add 6366 8267
execute if score #preload switch.data matches 2 in switch:game run forceload add 6366 8331
execute if score #preload switch.data matches 2 in switch:game run forceload add 6366 8395
execute if score #preload switch.data matches 3 in switch:game run forceload add 6206 8235
execute if score #preload switch.data matches 3 in switch:game run forceload add 6206 8299
execute if score #preload switch.data matches 3 in switch:game run forceload add 6206 8363
execute if score #preload switch.data matches 3 in switch:game run forceload add 6206 8427
execute if score #preload switch.data matches 3 in switch:game run forceload add 6270 8235
execute if score #preload switch.data matches 3 in switch:game run forceload add 6270 8427
execute if score #preload switch.data matches 3 in switch:game run forceload add 6334 8235
execute if score #preload switch.data matches 3 in switch:game run forceload add 6334 8427
execute if score #preload switch.data matches 3 in switch:game run forceload add 6398 8235
execute if score #preload switch.data matches 3 in switch:game run forceload add 6398 8299
execute if score #preload switch.data matches 3 in switch:game run forceload add 6398 8363
execute if score #preload switch.data matches 3 in switch:game run forceload add 6398 8427

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/smithed_summit_2024/preload 3t

