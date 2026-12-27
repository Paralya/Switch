
#> switch:modes/infected/secrets/lost_graveyard/dropped_ingot
#
# @executed	as @e[type=item,tag=!switch.infected.item]
#
# @within	switch:modes/infected/secrets/lost_graveyard/_tick [ as @e[type=item,tag=!switch.infected.item] ]
#

execute on origin run scoreboard players set @s switch.temp.took_ingot 0
kill @s

