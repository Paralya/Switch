
#> switch:welcome/journey/world/467
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/467_470
#

tp 5317c4-0-0-4-0 10050.466 141.0 -11947.227 -1.184 79.446
tp 5317c4-0-0-4-1 10042.036 141.0 -11954.388 -45.949 2.605
tp 5317c4-0-0-4-2 10044.854 141.0 -11945.517 88.957 79.241
tp 5317c4-0-0-4-4 10050.518 141.0 -11956.447 178.787 79.441
execute as 5317c4-0-0-4-4 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-4-5 10055.777 141.0 -11945.49 -90.324 79.372
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1.4
execute at @s run playsound block.wood.place ambient @s ^0 ^0 ^ 100000 1.2

