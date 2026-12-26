
#> switch:competitive/squads/turns/begin
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/squads/begin/minigolf
#			switch:competitive/squads/begin/race
#

# A player who was away when the last game ended still has the tag of a ball that is over
tag @a[tag=!detached] remove switch.turns_done
scoreboard players set @a[tag=!detached] switch.competitive.turns 0
scoreboard players set @a[tag=!detached] switch.competitive.idle 0
tag @a[tag=!detached] add switch.watcher
execute as @a[tag=!detached,sort=random] run function switch:competitive/squads/turns/take_first
execute as @a[tag=switch.watcher] run gamemode spectator @s

