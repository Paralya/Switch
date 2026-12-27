
#> switch:welcome/journey/world/282
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/281_284
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10034.14,135.6,-9956.28],Rotation:[-140.87f,3.46f],OnGround:1b}
tp 5317c4-0-0-2-0 10037.448 132.0 -9974.828 3.937 -7.452
tp 5317c4-0-0-2-1 10033.328 133.177 -9974.612 -16.93 -1.484
tp 5317c4-0-0-2-2 10042.477 133.024 -9975.187 15.841 -1.522
tp 5317c4-0-0-2-3 10038.184 134.0 -9958.902 178.122 7.975
tp 5317c4-0-0-2-4 10040.781 134.0 -9959.135 185.229 4.282
execute as 5317c4-0-0-2-4 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-2-5 10028.801 114.0 -9954.315 -94.161 15.742
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10033.719 130.0 -9959.185 -88.034 8.545
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10042.791 127.252 -9958.592 92.719 10.535
tp 5317c4-0-0-2-8 10032.686 122.736 -9958.307 -91.335 9.988
execute at @s run playsound block.note_block.harp ambient @s ^-119676 ^1190801 ^ 100000 1.1892
execute at @s run playsound block.note_block.harp ambient @s ^-292472 ^1432855 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^271807 ^1132643 ^ 100000 0.6674
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

