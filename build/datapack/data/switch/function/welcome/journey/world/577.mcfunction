
#> switch:welcome/journey/world/577
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/576_578
#

tp 5317c4-0-0-5-0 6060.13 120.0 10061.932 -15.315 -2.219
execute as 5317c4-0-0-5-0 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
tp 5317c4-0-0-5-1 6062.2 120.0 10061.4 -3.356 -2.36
tp 5317c4-0-0-5-2 6061.643 121.177 10071.14 168.102 10.185
tp 5317c4-0-0-5-3 6071.854 120.0 10060.513 84.928 3.749
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-4 6046.0 120.0 10050.5 -92.243 3.017
tp 5317c4-0-0-5-5 6074.0 120.0 10050.5 91.411 2.552
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1.3

