
#> switch:modes/minigolf/turn/take_over
#
# @executed	as @a[tag=!...,scores={switch.alive=1,golf_ball.cooldown=0,golf_ball.shots=1..}]
#
# @within	switch:competitive/squads/turns/replace
#

scoreboard players set @s switch.alive 1
gamemode adventure @s
execute at @s run function golf_ball:summon
scoreboard players set @s golf_ball.cooldown -1
function switch:competitive/squads/turns/welcome {fr:"À vous de jouer !",en:"Your turn to play!"}

