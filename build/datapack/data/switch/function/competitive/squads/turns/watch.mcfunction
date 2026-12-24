
#> switch:competitive/squads/turns/watch
#
# @executed	as @a[tag=!...,scores={switch.alive=1,golf_ball.cooldown=0,golf_ball.shots=1..}]
#
# @within	switch:modes/minigolf/turn/give
#			switch:modes/race/turn/give
#			switch:competitive/squads/turns/tick [ as @a[tag=!...] ]
#

execute if entity @s[tag=switch.turns_done] run return run function switch:competitive/squads/turns/look_around
scoreboard players operation #group switch.competitive = @s switch.competitive.group
execute unless entity @a[tag=!detached,tag=!switch.watcher,predicate=switch:competitive/same_group] run return run function switch:competitive/squads/turns/replace
tag @s add switch.in_head
execute unless entity @s[gamemode=spectator] run gamemode spectator @s
spectate @a[tag=!detached,tag=!switch.watcher,predicate=switch:competitive/same_group,limit=1] @s

