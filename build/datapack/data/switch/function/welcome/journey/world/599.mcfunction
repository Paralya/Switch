
#> switch:welcome/journey/world/599
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/598_601
#

tp 5317c4-0-0-5-0 6060.241 120.0 10061.256 11.407 4.31
tp 5317c4-0-0-5-1 6062.148 120.0 10062.417 31.146 4.907
tp 5317c4-0-0-5-2 6059.189 120.0 10066.011 191.216 5.052
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-2 at @s run damage @s 1
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute as 5317c4-0-0-5-2 at @s run playsound minecraft:entity.arrow.hit ambient @a[distance=..64] ~ ~ ~ 1
tp 5317c4-0-0-5-3 6065.06 120.495 10061.677 84.526 25.193
tp 5317c4-0-0-5-4 6046.324 120.0 10050.488 -92.672 6.799
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6073.676 120.0 10050.497 90.524 5.426
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0

