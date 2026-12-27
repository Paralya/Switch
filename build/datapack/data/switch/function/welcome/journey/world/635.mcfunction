
#> switch:welcome/journey/world/635
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/633_635
#

tp 5317c4-0-0-5-0 6059.522 120.0 10061.74 -87.086 9.123
tp 5317c4-0-0-5-1 6061.519 120.0 10062.598 -272.173 8.036
execute as 5317c4-0-0-5-1 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-2 6058.522 120.753 10063.458 179.325 17.747
execute as 5317c4-0-0-5-2 at @s run swing @s mainhand whack 6
tp 5317c4-0-0-5-3 6064.482 120.0 10060.253 61.214 8.942
tp 5317c4-0-0-5-4 6056.317 120.0 10050.215 -88.614 9.237
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6063.676 120.0 10050.339 90.267 9.687
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-285432 ^1398366 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^42666 ^638576 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1

