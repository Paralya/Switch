
#> switch:welcome/journey/world/658
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/658_660
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.8,121.32,10050.52],Rotation:[-1.77f,-3.48f],OnGround:1b}
tp 5317c4-0-0-5-0 6058.761 121.252 10054.67 -163.335 20.828
tp 5317c4-0-0-5-1 6060.078 121.166 10057.156 -224.304 3.167
tp 5317c4-0-0-5-2 6058.099 121.0 10058.748 186.307 32.609
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-2 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-3 6060.835 121.252 10057.832 135.792 9.447
tp 5317c4-0-0-5-4 6057.982 120.0 10050.478 -1.49 -4.962
execute as 5317c4-0-0-5-4 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
tp 5317c4-0-0-5-5 6061.771 120.0 10050.439 3.968 -2.051
execute as 5317c4-0-0-5-5 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]

