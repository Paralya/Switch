
#> switch:welcome/journey/world/242
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/240_242
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10041.65,138.21,-9981.6],Rotation:[14.9f,5.11f],OnGround:1b}
tp 5317c4-0-0-2-0 10035.404 132.0 -9974.774 -30.625 -6.227
tp 5317c4-0-0-2-1 10028.117 132.0 -9975.038 8.46 -18.147
execute as 5317c4-0-0-2-1 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
tp 5317c4-0-0-2-2 10041.707 132.0 -9975.041 -30.341 -4.331
execute as 5317c4-0-0-2-2 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
tp 5317c4-0-0-2-3 10043.182 135.2 -9958.839 88.935 13.055
tp 5317c4-0-0-2-4 10049.691 134.0 -9959.31 87.953 8.815
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-5 10026.493 138.0 -9959.063 -88.292 7.887
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10023.743 130.0 -9959.287 -142.831 -0.209
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10053.0 126.0 -9958.8 90.311 7.316
tp 5317c4-0-0-2-8 10021.324 122.0 -9958.587 -87.831 8.652
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

