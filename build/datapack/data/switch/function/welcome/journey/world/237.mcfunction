
#> switch:welcome/journey/world/237
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/236_239
#

tp 5317c4-0-0-2-0 10035.096 132.0 -9974.831 -36.436 -4.2
tp 5317c4-0-0-2-1 10028.029 132.0 -9975.059 13.126 -18.147
execute as 5317c4-0-0-2-1 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
tp 5317c4-0-0-2-2 10042.45 132.0 -9974.859 -32.22 -4.501
execute as 5317c4-0-0-2-2 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
tp 5317c4-0-0-2-3 10044.811 134.0 -9958.882 88.243 9.96
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-3 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-4 10051.09 134.0 -9959.362 87.414 8.738
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-4 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-5 10025.09 138.0 -9959.071 -90.613 7.422
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-5 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-6 10023.6 130.0 -9959.0 -164.5 -4.724
tp 5317c4-0-0-2-7 10053.0 126.0 -9958.8 90.448 6.699
tp 5317c4-0-0-2-8 10021.0 122.0 -9958.6 -86.286 8.549
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1.1

