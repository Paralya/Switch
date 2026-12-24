
#> switch:competitive/squads/begin/pillars_of_fortune
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/squads/begin
#

scoreboard players set #squads switch.competitive 1
function switch:competitive/squads/teams/create


execute as @a[tag=!detached] run function switch:competitive/squads/brief {fr:"Le dernier groupe en vie gagne",en:"The last group alive wins"}

