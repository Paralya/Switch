
#> switch:welcome/journey/world/590
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/587_590
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.1,121.81,10059.62],Rotation:[-40.94f,7.26f],OnGround:1b}
tp 5317c4-0-0-5-0 6060.053 120.0 10061.379 3.689 2.952
execute as 5317c4-0-0-5-0 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
tp 5317c4-0-0-5-1 6062.244 120.0 10062.276 19.266 4.088
execute as 5317c4-0-0-5-1 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-2 6058.773 120.0 10068.841 187.852 4.032
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-3 6067.716 120.42 10061.079 75.939 4.62
tp 5317c4-0-0-5-4 6046.0 120.0 10050.5 -91.356 3.695
tp 5317c4-0-0-5-5 6074.0 120.0 10050.5 90.902 3.643
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1088000 ^ 100000 0.8909
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

