
#> switch:maps/survival/trackmania_stadium_2/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/trackmania_stadium_2/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"trackmania_stadium_2",area:"4159 6087 4351 6279",camera:"4392 6147"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 4392 6147

execute if score #preload switch.data matches 0 in switch:game run forceload add 4255 6183
execute if score #preload switch.data matches 1 in switch:game run forceload add 4223 6151
execute if score #preload switch.data matches 1 in switch:game run forceload add 4223 6215
execute if score #preload switch.data matches 1 in switch:game run forceload add 4287 6151
execute if score #preload switch.data matches 1 in switch:game run forceload add 4287 6215
execute if score #preload switch.data matches 2 in switch:game run forceload add 4191 6119
execute if score #preload switch.data matches 2 in switch:game run forceload add 4191 6183
execute if score #preload switch.data matches 2 in switch:game run forceload add 4191 6247
execute if score #preload switch.data matches 2 in switch:game run forceload add 4255 6119
execute if score #preload switch.data matches 2 in switch:game run forceload add 4255 6247
execute if score #preload switch.data matches 2 in switch:game run forceload add 4319 6119
execute if score #preload switch.data matches 2 in switch:game run forceload add 4319 6183
execute if score #preload switch.data matches 2 in switch:game run forceload add 4319 6247
execute if score #preload switch.data matches 3 in switch:game run forceload add 4159 6087
execute if score #preload switch.data matches 3 in switch:game run forceload add 4159 6151
execute if score #preload switch.data matches 3 in switch:game run forceload add 4159 6215
execute if score #preload switch.data matches 3 in switch:game run forceload add 4159 6279
execute if score #preload switch.data matches 3 in switch:game run forceload add 4223 6087
execute if score #preload switch.data matches 3 in switch:game run forceload add 4223 6279
execute if score #preload switch.data matches 3 in switch:game run forceload add 4287 6087
execute if score #preload switch.data matches 3 in switch:game run forceload add 4287 6279
execute if score #preload switch.data matches 3 in switch:game run forceload add 4351 6087
execute if score #preload switch.data matches 3 in switch:game run forceload add 4351 6151
execute if score #preload switch.data matches 3 in switch:game run forceload add 4351 6215
execute if score #preload switch.data matches 3 in switch:game run forceload add 4351 6279

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/trackmania_stadium_2/preload 3t

