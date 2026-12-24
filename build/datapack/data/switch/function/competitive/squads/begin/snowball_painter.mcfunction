
#> switch:competitive/squads/begin/snowball_painter
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/squads/begin
#

scoreboard players set #squads switch.competitive 1

scoreboard players set @a[tag=!detached] switch.competitive.shared 0
scoreboard players reset @a[tag=!detached] switch.temp.points

execute as @a[tag=!detached] run function switch:competitive/squads/brief {fr:"Vous peignez de la même couleur",en:"You paint with the same color"}

