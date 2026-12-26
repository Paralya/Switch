
#> switch:welcome/choice/moment/56
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment/54_57
#

data modify entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] item.components."minecraft:custom_model_data".floats[0] set value 56f
execute as @s at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.42 0.5946
execute as @s at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.22 0.5946

