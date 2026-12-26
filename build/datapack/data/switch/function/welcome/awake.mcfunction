
#> switch:welcome/awake
#
# @within	switch:welcome/arrive 20t append [ scheduled ]
#

posteffect remove @a switch:welcome/wake
execute as @a[team=switch.tutorial,scores={switch.tutorial=0}] at @s run function switch:player/tutorial/second

