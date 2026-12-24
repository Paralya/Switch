
#> switch:competitive/squads/turns/replace
#
# @executed	as @a[tag=!...,scores={switch.alive=1,golf_ball.cooldown=0,golf_ball.shots=1..}]
#
# @within	switch:competitive/squads/turns/watch
#

tag @s remove switch.watcher
scoreboard players add @s switch.competitive.turns 1
function switch:competitive/squads/turns/look_around
execute if data storage switch:main {current_game:"minigolf"} run function switch:modes/minigolf/turn/take_over
execute if data storage switch:main {current_game:"race"} run function switch:modes/race/turn/take_over

