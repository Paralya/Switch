
#> switch:translations/common/joined_reconnect
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/call_of_duty/joined
#			switch:modes/capture_the_flag/joined
#			switch:modes/laser_game/joined
#			switch:modes/rush_the_flag/joined
#			switch:modes/rush_the_point/joined
#

# French
execute if score #reconnect switch.data matches 1 run tellraw @s[scores={switch.lang=0}] [{"text":"Re ! Tu as fini de rage-quit ?","color":"#FF3347"}]

# English
execute if score #reconnect switch.data matches 1 run tellraw @s[scores={switch.lang=1}] [{"text":"Welcome back! Are you done with rage-quit?","color":"#FF3347"}]

