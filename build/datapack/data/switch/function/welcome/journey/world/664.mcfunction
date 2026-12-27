
#> switch:welcome/journey/world/664
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/664_666
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.8,121.6,10047.7],Rotation:[0.0f,0.0f],OnGround:0b}
tp 5317c4-0-0-5-0 6059.161 120.0 10052.918 -168.608 25.244
execute as 5317c4-0-0-5-0 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-5-0 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-1 6059.683 120.495 10055.614 -206.324 11.9
tp 5317c4-0-0-5-2 6058.335 121.634 10057.793 189.144 6.197
tp 5317c4-0-0-5-3 6060.397 121.13 10057.244 147.033 6.162
tp 5317c4-0-0-5-4 6058.198 120.0 10050.797 -1.246 -4.372
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6061.517 120.0 10050.742 8.807 -1.664
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-212778 ^1258945 ^ 100000 1.3348

