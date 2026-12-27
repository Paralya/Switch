
#> switch:welcome/journey/world/668
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/667_669
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.8,121.68,10047.56],Rotation:[0.0f,0.82f],OnGround:0b}
tp 5317c4-0-0-5-0 6059.403 120.0 10051.586 -173.439 12.626
execute as 5317c4-0-0-5-0 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-1 6059.815 120.0 10054.438 -194.56 17.001
execute as 5317c4-0-0-5-1 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-2 6058.47 121.91 10057.751 189.433 18.244
tp 5317c4-0-0-5-3 6060.324 121.405 10057.715 159.825 18.353
tp 5317c4-0-0-5-4 6058.235 120.0 10051.828 -1.22 -10.583
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-4 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-5 6061.34 120.0 10051.758 9.474 -5.982
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 1.2

