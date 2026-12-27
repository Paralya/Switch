
#> switch:welcome/journey/world/632
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/629_632
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.49,121.21,10058.01],Rotation:[-37.47f,-0.59f],OnGround:0b}
tp 5317c4-0-0-5-0 6059.2 120.0 10062.392 -95.195 8.786
execute as 5317c4-0-0-5-0 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-1 6061.68 120.0 10063.142 -273.065 7.354
tp 5317c4-0-0-5-2 6058.857 120.0 10064.428 178.993 15.853
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-3 6063.546 120.298 10060.308 50.557 16.951
tp 5317c4-0-0-5-4 6055.475 120.0 10050.201 -89.112 9.893
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6064.518 120.0 10050.348 90.888 9.947
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-319146 ^1153463 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^27720 ^831538 ^ 100000 0.9439

