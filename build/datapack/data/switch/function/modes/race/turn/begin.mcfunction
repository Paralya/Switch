
#> switch:modes/race/turn/begin
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/race/start
#

scoreboard players reset @a[tag=switch.watcher] switch.alive
execute as @a[tag=switch.watcher] run function switch:competitive/squads/turns/reach_player

