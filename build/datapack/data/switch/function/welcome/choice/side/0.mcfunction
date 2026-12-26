
#> switch:welcome/choice/side/0
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/-4
#			switch:welcome/choice/look/-3
#			switch:welcome/choice/look/-2
#			switch:welcome/choice/look/-1
#			switch:welcome/choice/look/0
#			switch:welcome/choice/look/1
#			switch:welcome/choice/look/2
#			switch:welcome/choice/look/3
#			switch:welcome/choice/look/4
#

scoreboard players set @s switch.welcome.side 0
data modify entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] item.components."minecraft:custom_model_data".floats[0] set value 56f

