
#> switch:welcome/journey/world/465
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/464_466
#

tp 5317c4-0-0-4-0 10050.472 141.0 -11946.979 -1.387 79.627
execute as 5317c4-0-0-4-0 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-4-1 10042.153 141.0 -11954.388 -44.383 2.62
tp 5317c4-0-0-4-2 10044.55 141.0 -11945.51 88.611 79.164
execute as 5317c4-0-0-4-2 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-4-3 10058.5 143.0 -11954.5 55.097 30.798
tp 5317c4-0-0-4-4 10050.515 141.0 -11956.576 178.351 79.566
tp 5317c4-0-0-4-5 10056.022 141.0 -11945.491 -90.406 79.679
execute as 5317c4-0-0-4-5 at @s run data modify entity @s pose set value "crouching"
execute as 5317c4-0-0-4-5 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1.3

