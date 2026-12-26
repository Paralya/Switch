
#> switch:modes/infected/death/zombie_give
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/infected/death/zombie_spawn
#			switch:modes/infected/death/zombie_transform
#

# A dead zombie comes back through here too, and only a player turning into one gets the card, over the ambiance
posteffect add @s switch:ambiance/infected
execute unless entity @s[team=switch.temp.zombie] run function switch:engine/role_card/infected/zombie
team join switch.temp.zombie @s
scoreboard players reset @s switch.temp.infection
attribute @s attack_damage base set 0.00001
attribute @s attack_speed base set 1024
effect clear @s
effect give @s hunger infinite 0 true
effect give @s resistance infinite 0 true
clear @s

# Give stuff depending on player's upgrades
function switch:modes/infected/death/zombie_upgrades

