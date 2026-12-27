
#> switch:welcome/journey/world/461
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/460_463
#

tp 5317c4-0-0-4-0 10050.487 141.0 -11946.257 -1.055 79.813
execute as 5317c4-0-0-4-0 at @s run data modify entity @s pose set value "standing"
execute as 5317c4-0-0-4-0 at @s run item replace entity @s weapon.mainhand with target
tp 5317c4-0-0-4-1 10042.324 141.0 -11954.384 -42.223 3.013
tp 5317c4-0-0-4-2 10044.291 141.0 -11945.505 88.886 79.062
tp 5317c4-0-0-4-3 10058.5 143.252 -11954.5 90.637 89.755
execute as 5317c4-0-0-4-3 at @s run item replace entity @s weapon.mainhand with chiseled_bookshelf
tp 5317c4-0-0-4-4 10050.509 141.0 -11956.72 179.169 79.453
tp 5317c4-0-0-4-5 10056.72 141.0 -11945.494 -90.015 80.041
execute as 5317c4-0-0-4-5 at @s run data modify entity @s pose set value "standing"
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1.1

