
#> switch:competitive/squads/turns/begin
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/squads/begin/minigolf
#			switch:competitive/squads/begin/race
#

scoreboard players set @a[tag=!detached] switch.competitive.turns 0
scoreboard players set @a[tag=!detached] switch.competitive.idle 0
tag @a[tag=!detached] add switch.watcher
execute as @a[tag=!detached,sort=random] run function switch:competitive/squads/turns/take_first
execute as @a[tag=switch.watcher] run gamemode spectator @s

