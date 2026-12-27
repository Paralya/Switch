
#> switch:welcome/journey/world/628
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/625_628
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.26,121.25,10058.86],Rotation:[-44.21f,0.23f],OnGround:0b}
tp 5317c4-0-0-5-0 6058.743 120.0 10063.313 -141.578 8.984
execute as 5317c4-0-0-5-0 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-1 6062.361 120.0 10063.333 -205.455 34.809
tp 5317c4-0-0-5-2 6058.514 120.0 10065.273 186.832 11.71
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-2 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-3 6062.407 120.961 10060.61 38.471 4.435
tp 5317c4-0-0-5-4 6054.353 120.0 10050.189 -89.656 10.417
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-4 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-5 6065.64 120.0 10050.379 92.181 10.052
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-5 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute at @s run playsound block.note_block.harp ambient @s ^-285432 ^1398366 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^42666 ^638576 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1

