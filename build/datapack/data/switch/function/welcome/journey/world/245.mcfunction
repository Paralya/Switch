
#> switch:welcome/journey/world/245
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/243_246
#

tp 5317c4-0-0-2-0 10035.581 132.0 -9974.727 -28.324 -8.248
execute as 5317c4-0-0-2-0 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
tp 5317c4-0-0-2-1 10028.117 132.0 -9975.038 1.691 -17.504
tp 5317c4-0-0-2-2 10041.083 132.0 -9975.207 -29.43 -4.509
execute as 5317c4-0-0-2-2 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
tp 5317c4-0-0-2-3 10042.324 134.736 -9958.819 89.077 13.649
tp 5317c4-0-0-2-4 10048.636 135.001 -9959.266 87.878 10.58
tp 5317c4-0-0-2-5 10027.334 138.0 -9959.032 -86.815 8.241
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10024.371 130.0 -9959.617 -96.597 7.83
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10053.0 126.0 -9958.8 90.512 8.51
tp 5317c4-0-0-2-8 10022.081 122.0 -9958.56 -88.839 8.337
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1.6

