
#> switch:welcome/journey/world/279
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/278_280
#

tp 5317c4-0-0-2-0 10037.573 132.0 -9974.821 1.822 -4.923
execute as 5317c4-0-0-2-0 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
tp 5317c4-0-0-2-1 10033.15 133.166 -9974.556 -16.296 -2.469
tp 5317c4-0-0-2-2 10042.286 133.249 -9975.231 16.367 -2.37
tp 5317c4-0-0-2-3 10038.069 134.0 -9958.9 178.633 8.671
execute as 5317c4-0-0-2-3 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-2-4 10040.932 134.0 -9959.122 183.881 7.092
tp 5317c4-0-0-2-5 10028.592 114.0 -9954.222 -140.748 54.236
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10032.891 130.0 -9959.218 -87.644 9.654
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10043.657 127.001 -9958.581 91.357 9.777
tp 5317c4-0-0-2-8 10031.828 123.2 -9958.314 -90.868 9.868

