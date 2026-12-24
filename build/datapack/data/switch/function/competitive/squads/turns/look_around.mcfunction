
#> switch:competitive/squads/turns/look_around
#
# @executed	as @a[tag=!...,scores={switch.alive=1,golf_ball.cooldown=0,golf_ball.shots=1..}]
#
# @within	switch:competitive/squads/turns/watch
#			switch:competitive/squads/turns/replace
#

execute unless entity @s[tag=switch.in_head] run return 0
tag @s remove switch.in_head
spectate

