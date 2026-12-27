
#> switch:welcome/journey/world/625
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/625_628
#

tp 5317c4-0-0-5-0 6058.729 120.0 10063.884 -119.326 -1.325
execute as 5317c4-0-0-5-0 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-5-0 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-1 6062.568 120.0 10063.29 -201.445 35.165
execute as 5317c4-0-0-5-1 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-5-1 at @s run item replace entity @s weapon.mainhand with air
execute as 5317c4-0-0-5-1 at @s run item replace entity @s armor.chest with rotten_flesh[equippable={slot:"chest",asset_id:"switch:zombie_armor"}]
execute as 5317c4-0-0-5-1 at @s run item replace entity @s armor.legs with rotten_flesh[equippable={slot:"legs",asset_id:"switch:zombie_armor"}]
execute as 5317c4-0-0-5-1 at @s run item replace entity @s armor.feet with rotten_flesh[equippable={slot:"feet",asset_id:"switch:zombie_armor"}]
execute as 5317c4-0-0-5-1 at @s run particle firework ~ ~1 ~ 0 0 0 0.25 50 force @a[distance=..64]
execute as 5317c4-0-0-5-1 at @s run playsound minecraft:entity.firework_rocket.twinkle ambient @a[distance=..64] ~ ~ ~ 1
tp 5317c4-0-0-5-2 6058.598 120.0 10065.86 178.398 3.687
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-3 6061.479 120.634 10060.92 43.207 14.176
tp 5317c4-0-0-5-4 6053.511 120.0 10050.187 -89.661 10.415
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6066.481 120.0 10050.406 91.427 9.542
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-89598 ^438949 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^-239353 ^1172621 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^-389973 ^1409445 ^ 100000 1.5874
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1088000 ^ 100000 0.9439
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

