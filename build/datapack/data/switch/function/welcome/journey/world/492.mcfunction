
#> switch:welcome/journey/world/492
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/490_493
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10042.58,143.92,-11950.24],Rotation:[-91.79f,6.34f],OnGround:0b}
tp 5317c4-0-0-4-0 10050.335 141.0 -11949.128 113.808 2.503
tp 5317c4-0-0-4-1 10041.184 141.0 -11954.297 -60.132 3.07
tp 5317c4-0-0-4-2 10046.43 141.0 -11945.567 89.312 78.039
tp 5317c4-0-0-4-3 10058.5 145.252 -11954.5 89.836 90.0
execute as 5317c4-0-0-4-3 at @s run item replace entity @s weapon.mainhand with gold_block
tp 5317c4-0-0-4-4 10050.634 141.0 -11956.875 283.729 -19.565
tp 5317c4-0-0-4-5 10056.472 141.0 -11945.031 -235.556 3.431
execute as 5317c4-0-0-4-5 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute at @s run playsound block.note_block.harp ambient @s ^-89598 ^438949 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^222726 ^1091099 ^ 100000 0.7071
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

