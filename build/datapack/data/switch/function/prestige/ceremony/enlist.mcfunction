
#> switch:prestige/ceremony/enlist
#
# @executed	as @a[tag=switch.prestige.pending,sort=random]
#
# @within	switch:prestige/ceremony/start [ as @a[tag=switch.prestige.pending,sort=random] ]
#

execute if score #heroes switch.data matches 4.. run return fail
tag @s add switch.prestige.hero
execute store result score @s switch.prestige.slot run scoreboard players add #heroes switch.data 1

