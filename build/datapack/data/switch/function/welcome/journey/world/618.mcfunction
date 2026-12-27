
#> switch:welcome/journey/world/618
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/617_620
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6057.98,121.35,10059.66],Rotation:[-49.46f,2.04f],OnGround:1b}
tp 5317c4-0-0-5-0 6059.087 120.121 10063.454 -6.535 28.08
execute as 5317c4-0-0-5-0 at @s run damage @s 1
execute as 5317c4-0-0-5-0 at @s run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute as 5317c4-0-0-5-0 at @s run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 1
tp 5317c4-0-0-5-1 6061.866 120.0 10063.496 -141.81 25.22
tp 5317c4-0-0-5-2 6058.772 120.817 10065.687 188.409 -2.063
tp 5317c4-0-0-5-3 6061.403 121.177 10061.55 63.75 8.698
execute as 5317c4-0-0-5-3 at @s run swing @s mainhand whack 6
tp 5317c4-0-0-5-4 6051.547 120.0 10050.206 -91.421 8.801
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6068.445 120.0 10050.411 89.921 9.149
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-239353 ^1172621 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^-487468 ^1378764 ^ 100000 1.7818
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1088000 ^ 100000 0.9439
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

