
#> switch:welcome/journey/world/597
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/595_597
#

tp 5317c4-0-0-5-0 6060.093 120.0 10061.08 11.035 4.058
execute as 5317c4-0-0-5-0 at @s run item replace entity @s weapon.mainhand with bow
execute as 5317c4-0-0-5-0 at @s run summon arrow 6060.092872702439 121.5 10061.080025975478 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-0.540d,-0.162d,2.947d],crit:1b,damage:0.1d,pickup:0b}
execute as 5317c4-0-0-5-0 at @s run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 0.6
tp 5317c4-0-0-5-1 6062.271 120.0 10062.057 28.962 4.472
tp 5317c4-0-0-5-2 6059.066 120.0 10066.644 191.238 4.653
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-2 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-3 6065.641 121.024 10061.56 83.27 23.721
tp 5317c4-0-0-5-4 6046.0 120.0 10050.5 -90.961 2.783
tp 5317c4-0-0-5-5 6074.0 120.0 10050.5 90.907 2.111
execute at @s run playsound block.note_block.harp ambient @s ^-149334 ^422378 ^ 100000 1.7818
execute at @s run playsound block.note_block.harp ambient @s ^-398934 ^1128354 ^ 100000 1.7818
execute at @s run playsound block.note_block.harp ambient @s ^388304 ^1098171 ^ 100000 0.5612
execute at @s run playsound block.note_block.harp ambient @s ^271807 ^1132643 ^ 100000 0.6674
execute at @s run playsound block.note_block.harp ambient @s ^77652 ^1162209 ^ 100000 0.8909
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1088000 ^ 100000 0.8909
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

