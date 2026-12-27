
#> switch:welcome/journey/world/288
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/285_288
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10034.07,135.6,-9956.17],Rotation:[-141.78f,2.61f],OnGround:0b}
tp 5317c4-0-0-2-0 10036.99 132.0 -9974.841 -0.655 -6.48
tp 5317c4-0-0-2-1 10033.592 132.0 -9974.694 -16.613 -3.967
execute as 5317c4-0-0-2-1 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
tp 5317c4-0-0-2-2 10042.694 132.0 -9975.137 15.146 -4.778
tp 5317c4-0-0-2-3 10037.792 134.0 -9959.291 99.867 8.671
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-4 10040.358 134.0 -9959.453 93.214 11.047
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-5 10029.696 114.0 -9954.45 -88.043 8.552
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10035.399 130.0 -9959.124 -87.506 8.852
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10041.07 126.0 -9958.635 92.266 9.92
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-7 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-8 10034.579 122.0 -9958.322 -91.099 9.297
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-8 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3

