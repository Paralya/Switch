
#> switch:competitive/intermission
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/launch
#			switch:competitive/engine_start
#

gamerule minecraft:send_command_feedback false
scoreboard players set #engine_state switch.data 2
scoreboard players set #voting_timer switch.data -1
execute as @a[tag=switch.competitive.waiting] run function switch:competitive/end_wait
execute as @a[tag=!detached] run function switch:competitive/arrive

function switch:competitive/clock
execute if score #results switch.competitive matches 1 as @a[tag=!detached,tag=switch.competitive.player] if score @s switch.competitive.game = #game switch.competitive run function switch:competitive/points/report
scoreboard players set #results switch.competitive 0
execute if score #left switch.competitive matches ..0 run return run function switch:competitive/finish
execute if score #last_game switch.competitive matches 1 run return run function switch:competitive/finish

function switch:competitive/board/build
function switch:competitive/vote/start

