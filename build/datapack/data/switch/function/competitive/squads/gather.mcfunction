
#> switch:competitive/squads/gather
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/castagne/start
#			switch:modes/sus_ouistiti/start
#

tag @a[tag=!detached] add switch.competitive.uncounted
execute as @a[tag=switch.competitive.uncounted,sort=random] at @s run function switch:competitive/squads/gather_mates

