
#> switch:competitive/squads/begin/race
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/squads/begin
#

scoreboard players set #squads switch.competitive 1


function switch:competitive/squads/turns/begin
execute as @a[tag=!detached] run function switch:competitive/squads/brief {fr:"Vous changez de pilote à chaque point de passage",en:"You change drivers at every checkpoint"}

