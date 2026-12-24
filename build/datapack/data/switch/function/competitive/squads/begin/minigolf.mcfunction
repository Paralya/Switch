
#> switch:competitive/squads/begin/minigolf
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/squads/begin
#

scoreboard players set #squads switch.competitive 1

scoreboard players set @a[tag=!detached] switch.competitive.shared 0
scoreboard players reset @a[tag=!detached] golf_ball.shots
function switch:competitive/squads/turns/begin
execute as @a[tag=!detached] run function switch:competitive/squads/brief {fr:"Une seule balle, vous jouez chacun votre tour",en:"A single ball, and you play in turn"}

