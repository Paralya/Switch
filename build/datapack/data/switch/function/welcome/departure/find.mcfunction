
#> switch:welcome/departure/find
#
# @executed	as @a[scores={switch.welcome=0..998,switch.welcome.language=10..}] & at @s
#
# @within	switch:welcome/departure/tick [ as @a[scores={switch.welcome=0..998,switch.welcome.language=10..}] & at @s ]
#

scoreboard players set @s switch.welcome.place 655
execute unless entity @a[scores={switch.welcome=999..1670,switch.welcome.place=655}] run return run function switch:welcome/departure/leave
scoreboard players set @s switch.welcome.place 95
execute unless entity @a[scores={switch.welcome=999..1670,switch.welcome.place=95}] run return run function switch:welcome/departure/leave
scoreboard players set @s switch.welcome.place 207
execute unless entity @a[scores={switch.welcome=999..1670,switch.welcome.place=207}] run return run function switch:welcome/departure/leave
scoreboard players set @s switch.welcome.place 319
execute unless entity @a[scores={switch.welcome=999..1670,switch.welcome.place=319}] run return run function switch:welcome/departure/leave
scoreboard players set @s switch.welcome.place 431
execute unless entity @a[scores={switch.welcome=999..1670,switch.welcome.place=431}] run return run function switch:welcome/departure/leave
scoreboard players set @s switch.welcome.place 543
execute unless entity @a[scores={switch.welcome=999..1670,switch.welcome.place=543}] run return run function switch:welcome/departure/leave

