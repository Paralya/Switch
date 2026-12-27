
#> switch:welcome/journey/world/258
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/255_258
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10034.12,134.34,-9975.64],Rotation:[-10.58f,-1.92f],OnGround:1b}
tp 5317c4-0-0-2-0 10036.262 132.0 -9974.613 -8.724 -3.764
execute as 5317c4-0-0-2-0 at @s run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-1 10030.812 133.252 -9974.495 -41.084 -1.428
tp 5317c4-0-0-2-2 10040.126 132.0 -9975.407 39.896 5.415
execute as 5317c4-0-0-2-2 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
tp 5317c4-0-0-2-3 10038.43 134.0 -9958.832 94.823 7.212
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-4 10044.725 134.0 -9959.112 86.263 8.736
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-5 10028.53 135.89 -9955.628 -173.91 14.183
tp 5317c4-0-0-2-6 10028.203 131.122 -9959.593 -86.292 10.691
tp 5317c4-0-0-2-7 10050.251 126.0 -9958.751 88.016 9.801
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10025.712 122.0 -9958.508 -88.475 9.254
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

