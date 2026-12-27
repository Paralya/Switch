
#> switch:welcome/journey/world/481
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/479_482
#

tp 5317c4-0-0-4-0 10050.43 141.0 -11949.342 -0.596 78.568
tp 5317c4-0-0-4-1 10041.217 141.0 -11954.303 -58.049 2.986
execute as 5317c4-0-0-4-1 at @s run execute positioned 10042.1 142.4 -11953.9 run tp @e[type=item_display,tag=switch.welcome.prop,distance=..0.5] 10049.7 140.6 -11947.7
tp 5317c4-0-0-4-2 10045.688 141.0 -11945.539 88.333 78.481
tp 5317c4-0-0-4-3 10058.5 144.0 -11954.5 97.628 29.237
tp 5317c4-0-0-4-4 10050.553 142.001 -11955.744 225.936 32.076
tp 5317c4-0-0-4-5 10055.721 141.0 -11945.464 -229.869 7.679
execute as 5317c4-0-0-4-5 at @s run data modify entity @s pose set value "standing"
execute at @s run playsound block.wood.place ambient @s ^0 ^0 ^ 100000 1
execute at @s run playsound entity.arrow.shoot ambient @s ^0 ^640000 ^ 100000 1
execute at @s run playsound block.note_block.harp ambient @s ^33051 ^991449 ^ 100000 0.9439
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

