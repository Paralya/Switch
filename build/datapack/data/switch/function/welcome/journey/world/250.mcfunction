
#> switch:welcome/journey/world/250
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/247_250
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.8,134.4,-9977.0],Rotation:[-8.0f,-1.0f],OnGround:1b}
tp 5317c4-0-0-2-0 10035.799 133.249 -9974.659 -22.342 -4.25
execute as 5317c4-0-0-2-0 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
tp 5317c4-0-0-2-1 10028.975 132.0 -9974.551 -82.861 6.942
execute as 5317c4-0-0-2-1 at @s run particle block{block_state:"minecraft:white_stained_glass"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-1 at @s run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-2 10040.633 133.249 -9975.324 41.298 5.069
tp 5317c4-0-0-2-3 10040.743 134.0 -9958.799 90.96 9.425
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-4 10047.205 134.736 -9959.211 88.58 13.59
tp 5317c4-0-0-2-5 10028.478 138.02 -9957.973 -92.039 9.168
tp 5317c4-0-0-2-6 10025.731 130.0 -9959.691 -88.398 8.377
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10052.441 126.0 -9958.793 88.965 8.537
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10023.469 122.0 -9958.555 -89.91 9.195
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-15999 ^159198 ^ 100000 1.1892
execute at @s run playsound block.note_block.harp ambient @s ^316804 ^1007359 ^ 100000 0.5946
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 0.5946
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

