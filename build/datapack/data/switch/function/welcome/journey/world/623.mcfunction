
#> switch:welcome/journey/world/623
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/621_624
#

tp 5317c4-0-0-5-0 6058.713 120.314 10063.86 -116.757 -1.585
execute as 5317c4-0-0-5-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-5-0 at @s run playsound minecraft:entity.player.attack.strong ambient @a[distance=..64] ~ ~ ~ 1
tp 5317c4-0-0-5-1 6062.205 120.0 10063.406 -195.218 35.41
tp 5317c4-0-0-5-2 6058.864 120.0 10066.076 185.989 17.157
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-2 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-3 6060.589 120.0 10061.258 47.944 24.962
execute as 5317c4-0-0-5-3 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-5-3 at @s run damage @s 1
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute as 5317c4-0-0-5-3 at @s run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 1
tp 5317c4-0-0-5-4 6052.95 120.0 10050.188 -90.078 9.548
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6067.042 120.0 10050.414 90.876 10.108
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0

