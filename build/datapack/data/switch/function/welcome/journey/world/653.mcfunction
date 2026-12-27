
#> switch:welcome/journey/world/653
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/652_654
#

tp 5317c4-0-0-5-0 6058.46 120.42 10056.195 -164.708 10.274
tp 5317c4-0-0-5-1 6060.72 120.0 10058.553 -237.107 3.957
execute as 5317c4-0-0-5-1 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-2 6058.04 121.166 10059.239 195.626 -8.105
tp 5317c4-0-0-5-3 6061.481 120.42 10059.121 121.557 -1.1
tp 5317c4-0-0-5-4 6057.766 120.0 10050.483 -2.489 -0.601
execute as 5317c4-0-0-5-4 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
tp 5317c4-0-0-5-5 6061.987 120.0 10050.443 -0.579 3.53
execute as 5317c4-0-0-5-5 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
execute at @s run playsound block.note_block.harp ambient @s ^-74659 ^441735 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^-199446 ^1180064 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^388304 ^1098171 ^ 100000 0.5612
execute at @s run playsound block.note_block.harp ambient @s ^271807 ^1132643 ^ 100000 0.6674
execute at @s run playsound block.note_block.harp ambient @s ^77652 ^1162209 ^ 100000 0.8909
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1088000 ^ 100000 0.8909
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

