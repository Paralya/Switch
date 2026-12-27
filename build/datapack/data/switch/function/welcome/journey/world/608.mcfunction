
#> switch:welcome/journey/world/608
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/606_609
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6057.86,121.44,10059.88],Rotation:[-49.81f,3.55f],OnGround:0b}
tp 5317c4-0-0-5-0 6059.789 120.42 10062.478 -51.785 5.952
tp 5317c4-0-0-5-1 6061.567 120.894 10062.492 -63.636 10.03
tp 5317c4-0-0-5-2 6059.774 120.0 10065.992 191.013 12.628
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-3 6063.946 120.0 10061.474 84.495 10.908
tp 5317c4-0-0-5-4 6048.747 120.0 10050.38 -92.388 8.649
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6071.251 120.0 10050.462 91.499 9.033
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-425601 ^1203778 ^ 100000 1.7818

