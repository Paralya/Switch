
#> switch:welcome/journey/world/609
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/606_609
#

tp 5317c4-0-0-5-0 6059.684 120.753 10062.559 -77.538 13.634
tp 5317c4-0-0-5-1 6061.528 120.913 10062.649 -85.374 12.534
execute as 5317c4-0-0-5-1 at @s run damage @s 1
execute as 5317c4-0-0-5-1 at @s run playsound minecraft:entity.zombie.hurt ambient @a[distance=..64] ~ ~ ~ 1
execute as 5317c4-0-0-5-1 at @s run particle lava ~ ~1 ~ 0.35 0.5 0.35 0 5 force @a[distance=..64]
tp 5317c4-0-0-5-2 6059.765 120.0 10065.817 187.377 10.998
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-2 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-3 6063.91 120.0 10061.478 82.034 9.614
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-4 6049.027 120.0 10050.369 -92.577 8.53
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6070.97 120.0 10050.455 91.47 9.14
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0

