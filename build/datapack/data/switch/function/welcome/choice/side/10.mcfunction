
#> switch:welcome/choice/side/10
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/-12
#			switch:welcome/choice/look/-11
#			switch:welcome/choice/look/-10
#			switch:welcome/choice/look/-9
#			switch:welcome/choice/look/-8
#			switch:welcome/choice/look/-7
#			switch:welcome/choice/look/-6
#			switch:welcome/choice/look/-5
#

scoreboard players set @s switch.welcome.side 10
data modify entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] item.components."minecraft:custom_model_data".floats[0] set value 100f
execute as @s at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 0.5 1.5

