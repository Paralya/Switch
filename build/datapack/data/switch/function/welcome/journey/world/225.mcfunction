
#> switch:welcome/journey/world/225
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/224_227
#

function switch:utils/read_profile
function switch:welcome/scenes/shoot with storage switch:temp
tp 5317c4-0-0-2-0 10032.998 132.0 -9974.979 -32.712 -7.396
tp 5317c4-0-0-2-0 10033.151 132.0 -9974.959 -40.211 -5.12
tp 5317c4-0-0-2-1 10027.519 132.0 -9975.202 -6.742 -15.891
execute as 5317c4-0-0-2-1 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
tp 5317c4-0-0-2-1 10027.55 132.0 -9975.202 5.739 -18.318
tp 5317c4-0-0-2-2 10042.98 132.0 -9975.002 5.777 -7.768
execute as 5317c4-0-0-2-2 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
tp 5317c4-0-0-2-2 10042.951 132.0 -9975.0 -10.396 -6.624
tp 5317c4-0-0-2-3 10048.273 134.0 -9959.0 90.047 8.341
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-3 10048.076 134.0 -9959.001 90.188 8.431
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-4 10053.0 134.0 -9959.4 90.116 8.236
tp 5317c4-0-0-2-4 10053.0 134.0 -9959.4 89.951 8.338
tp 5317c4-0-0-2-5 10021.627 138.0 -9959.0 -90.179 8.495
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-5 10021.824 138.0 -9959.004 -91.435 8.6
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10023.6 130.0 -9959.0 -34.704 8.755
tp 5317c4-0-0-2-6 10023.6 130.0 -9959.0 -57.816 11.977
tp 5317c4-0-0-2-7 10053.0 126.0 -9958.8 90.369 8.064
tp 5317c4-0-0-2-7 10053.0 126.0 -9958.8 90.648 7.879
tp 5317c4-0-0-2-8 10021.0 122.0 -9958.6 -90.124 7.76
tp 5317c4-0-0-2-8 10021.0 122.0 -9958.6 -90.746 7.855
execute at @s run playsound block.barrel.open ambient @s ^0 ^480000 ^ 100000 0.5

