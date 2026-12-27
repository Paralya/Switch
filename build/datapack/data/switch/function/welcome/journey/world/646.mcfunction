
#> switch:welcome/journey/world/646
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/644_647
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.34,121.2,10055.22],Rotation:[-11.44f,-3.46f],OnGround:1b}
tp 5317c4-0-0-5-0 6058.605 120.817 10058.559 -138.241 17.462
tp 5317c4-0-0-5-1 6061.338 120.0 10060.411 -247.864 4.064
execute as 5317c4-0-0-5-1 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-2 6058.349 120.0 10060.299 209.034 26.845
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-2 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-3 6062.871 120.0 10060.829 102.308 0.38
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-4 6057.446 120.0 10050.338 -7.334 -3.838
tp 5317c4-0-0-5-5 6062.289 120.0 10050.407 -13.378 2.549
execute at @s run playsound block.note_block.harp ambient @s ^-292472 ^1432855 ^ 100000 1.4142
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1088000 ^ 100000 0.8909
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

