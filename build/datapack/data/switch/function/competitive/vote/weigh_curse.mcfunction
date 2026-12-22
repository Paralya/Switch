
#> switch:competitive/vote/weigh_curse
#
# @executed	as @a[tag=!detached,scores={switch.competitive.cursed=1..}]
#
# @within	switch:competitive/vote/weigh [ as @a[tag=!detached,scores={switch.competitive.cursed=1..}] ]
#

# What turns the vote of @s from its weight to the opposite
scoreboard players set @s switch.competitive.cursed 1
scoreboard players operation @s switch.competitive.cursed += @s switch.competitive.extra
scoreboard players operation @s switch.competitive.cursed *= #2 switch.data

