
#> switch:welcome/journey/world/317
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/316_318
#

tp 5317c4-0-0-2-0 10031.316 132.0 -9974.286 -10.748 29.672
tp 5317c4-0-0-2-1 10029.148 132.0 -9974.941 -22.814 5.758
tp 5317c4-0-0-2-2 10041.621 132.0 -9975.434 14.142 29.978
tp 5317c4-0-0-2-3 10036.229 114.0 -9955.327 186.652 65.748
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-3 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:blue_ice"} ~ ~ ~ 0 0 0 0.15 140 force @a[distance=..64]
execute as 5317c4-0-0-2-3 at @s run playsound minecraft:entity.player.big_fall ambient @a[distance=..64] ~ ~ ~ 0.7
execute as 5317c4-0-0-2-3 at @s run playsound minecraft:block.glass.fall ambient @a[distance=..64] ~ ~ ~ 0.8 0.75
execute as 5317c4-0-0-2-3 at @s run damage @s 1
tp 5317c4-0-0-2-4 10038.62 125.745 -9953.606 112.154 74.128
tp 5317c4-0-0-2-5 10037.044 114.0 -9954.112 -87.203 6.828
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-5 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-6 10037.658 130.0 -9957.701 22.985 65.898
tp 5317c4-0-0-2-7 10033.95 126.432 -9958.628 89.506 10.524
tp 5317c4-0-0-2-8 10042.753 122.0 -9958.448 -89.148 9.888
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-8 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute at @s run playsound block.note_block.harp ambient @s ^-149334 ^422378 ^ 100000 1.7818
execute at @s run playsound block.note_block.harp ambient @s ^-239353 ^1172621 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^232966 ^1141265 ^ 100000 0.7071
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1139200 ^ 100000 0.7071
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

