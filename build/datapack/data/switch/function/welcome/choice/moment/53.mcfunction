
#> switch:welcome/choice/moment/53
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment/50_53
#

data modify entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] item.components."minecraft:custom_model_data".floats[0] set value 53f
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 0.7 1.4
execute as @s at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.168 1.7818
execute as @s at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.6 1.1892

