
#> switch:modes/minigolf/turn/give
#
# @executed	as @a[tag=!...,scores={switch.alive=1,golf_ball.cooldown=0,golf_ball.shots=1..}]
#
# @within	switch:modes/minigolf/turn/tick [ as @a[tag=!...,scores={switch.alive=1,golf_ball.cooldown=0,golf_ball.shots=1..}] ]
#			switch:modes/minigolf/turn/tick [ as @a[tag=!...,scores={switch.alive=1}] ]
#

scoreboard players set @s golf_ball.cooldown -1
execute unless function switch:competitive/squads/turns/pass run return 0

execute on vehicle run tag @s add switch.given
ride @s dismount
clear @s
effect clear @s invisibility
attribute @s scale base reset
scoreboard players reset @s switch.alive
execute at @s as @a[tag=switch.next_turn] run function switch:modes/minigolf/turn/take
execute as @e[tag=switch.given] run tag @s remove switch.given
function switch:competitive/squads/turns/watch

