
#> switch:welcome/journey/world/613
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/610_613
#

tp 5317c4-0-0-5-0 6059.291 121.252 10062.973 -57.634 16.031
execute as 5317c4-0-0-5-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-5-0 at @s run playsound minecraft:entity.player.attack.strong ambient @a[distance=..64] ~ ~ ~ 1
tp 5317c4-0-0-5-1 6061.41 120.215 10063.327 -103.953 16.704
tp 5317c4-0-0-5-2 6059.123 120.0 10064.907 183.25 -4.109
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-2 at @s run damage @s 1
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute as 5317c4-0-0-5-2 at @s run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 1
tp 5317c4-0-0-5-3 6062.772 120.753 10061.7 76.457 2.142
tp 5317c4-0-0-5-4 6050.147 120.0 10050.3 -95.003 8.239
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6069.848 120.0 10050.43 91.246 9.099
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0

