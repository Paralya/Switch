
#> switch:competitive/squads/begin/thunder_spear
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/squads/begin
#

scoreboard players set #squads switch.competitive 1
function switch:competitive/squads/teams/create
scoreboard players set @a[tag=!detached] switch.competitive.shared 0
scoreboard players reset @a[tag=!detached] switch.temp.kills

execute as @a[tag=!detached] run function switch:competitive/squads/brief {fr:"Vos kills comptent ensemble",en:"Your kills count together"}

