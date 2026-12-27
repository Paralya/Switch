
#> switch:welcome/journey/world/640
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/640_643
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.95,121.2,10056.52],Rotation:[-21.38f,-2.2f],OnGround:0b}
tp 5317c4-0-0-5-0 6059.427 120.0 10060.687 -61.328 11.424
tp 5317c4-0-0-5-1 6061.708 120.0 10061.57 -252.449 13.002
tp 5317c4-0-0-5-2 6058.407 121.177 10062.075 209.024 32.311
tp 5317c4-0-0-5-3 6064.667 120.0 10060.608 73.96 5.553
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-4 6057.16 120.0 10050.232 -89.125 8.204
execute as 5317c4-0-0-5-4 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
tp 5317c4-0-0-5-5 6062.597 120.0 10050.34 89.951 9.273
execute as 5317c4-0-0-5-5 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]

