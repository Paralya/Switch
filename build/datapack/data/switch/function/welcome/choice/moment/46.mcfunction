
#> switch:welcome/choice/moment/46
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment/46_49
#

data modify entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] item.components."minecraft:custom_model_data".floats[0] set value 46f
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 0.7 1.4
execute as @s at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.6 1.5874

